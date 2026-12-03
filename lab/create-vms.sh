#!/usr/bin/env bash
# Creates the lab network and Rocky Linux 9 VMs defined in config.env.
# Safe to re-run: existing network / VMs are skipped.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=config.env
source "$SCRIPT_DIR/config.env"

GEN_DIR="$SCRIPT_DIR/.generated"
export LIBVIRT_DEFAULT_URI="$LIBVIRT_URI"

log()  { printf '\033[1;34m==>\033[0m %s\n' "$*"; }
warn() { printf '\033[1;33m!!\033[0m %s\n' "$*"; }
die()  { printf '\033[1;31mxx\033[0m %s\n' "$*" >&2; exit 1; }

mac_for() { printf '52:54:00:10:00:%02x' "$1"; }

# --- preflight -------------------------------------------------------------
preflight() {
  log "Preflight checks"
  for cmd in virsh virt-install qemu-img curl; do
    command -v "$cmd" >/dev/null || die "'$cmd' not found. On Bazzite run: ujust setup-virtualization (then reboot)"
  done
  virsh list >/dev/null 2>&1 \
    || die "Cannot talk to $LIBVIRT_URI. Is libvirtd running and is your user in the 'libvirt' group?"
  [[ -f "$SSH_PUBKEY_FILE" ]] \
    || die "SSH public key not found at $SSH_PUBKEY_FILE (create one with: ssh-keygen -t ed25519)"

  local need_mb=0 avail_mb entry
  for entry in "${VMS[@]}"; do
    IFS=: read -r _ _ _ ram _ <<<"$entry"
    need_mb=$((need_mb + ram))
  done
  avail_mb=$(awk '/MemAvailable/ {print int($2/1024)}' /proc/meminfo)
  if (( avail_mb < need_mb )); then
    warn "VMs need ${need_mb} MB RAM, only ${avail_mb} MB available right now. Lower ram_mb in config.env if the host struggles."
  fi
}

# --- network ---------------------------------------------------------------
create_network() {
  if virsh net-info "$NET_NAME" >/dev/null 2>&1; then
    log "Network $NET_NAME already exists"
  else
    log "Creating network $NET_NAME ($NET_PREFIX.0/24)"
    mkdir -p "$GEN_DIR"
    local hosts="" entry name octet
    for entry in "${VMS[@]}"; do
      IFS=: read -r name octet _ _ _ <<<"$entry"
      hosts+="      <host mac='$(mac_for "$octet")' name='$name' ip='$NET_PREFIX.$octet'/>"$'\n'
    done
    cat >"$GEN_DIR/$NET_NAME.xml" <<EOF
<network>
  <name>$NET_NAME</name>
  <forward mode='nat'/>
  <bridge name='$NET_BRIDGE' stp='on' delay='0'/>
  <domain name='lab.local' localOnly='yes'/>
  <ip address='$NET_PREFIX.1' netmask='255.255.255.0'>
    <dhcp>
      <range start='$NET_PREFIX.100' end='$NET_PREFIX.200'/>
$hosts    </dhcp>
  </ip>
</network>
EOF
    virsh net-define "$GEN_DIR/$NET_NAME.xml"
    virsh net-autostart "$NET_NAME"
  fi
  if ! virsh net-info "$NET_NAME" | grep -qE '^Active:\s+yes'; then
    virsh net-start "$NET_NAME"
  fi
}

# --- base image ------------------------------------------------------------
fetch_base_image() {
  local base="$IMAGE_DIR/$BASE_IMAGE_NAME"
  sudo mkdir -p "$IMAGE_DIR"
  if sudo test -f "$base"; then
    log "Base image already present: $base"
  else
    log "Downloading Rocky Linux 9 cloud image"
    sudo curl -fL --progress-bar -o "$base.part" "$BASE_IMAGE_URL"
    sudo mv "$base.part" "$base"
  fi
}

os_variant() {
  if virt-install --osinfo list 2>/dev/null | grep -qw rocky9; then
    echo rocky9
  else
    echo linux2022
  fi
}

# --- VMs -------------------------------------------------------------------
create_vm() {
  local name="$1" octet="$2" vcpus="$3" ram="$4" disk_gb="$5"
  local disk="$IMAGE_DIR/$name.qcow2" mac pubkey userdata metadata

  if virsh dominfo "$name" >/dev/null 2>&1; then
    log "VM $name already exists, skipping"
    return
  fi

  log "Creating $name ($NET_PREFIX.$octet, ${vcpus} vCPU, ${ram} MB, ${disk_gb} GB)"
  mac="$(mac_for "$octet")"
  pubkey="$(<"$SSH_PUBKEY_FILE")"

  mkdir -p "$GEN_DIR/$name"
  userdata="$GEN_DIR/$name/user-data"
  metadata="$GEN_DIR/$name/meta-data"
  local tpl
  tpl="$(<"$SCRIPT_DIR/cloud-init/user-data.tpl")"
  tpl="${tpl//__HOSTNAME__/$name}"
  tpl="${tpl//__TIMEZONE__/$VM_TIMEZONE}"
  tpl="${tpl//__VM_USER__/$VM_USER}"
  tpl="${tpl//__SSH_PUBKEY__/$pubkey}"
  printf '%s\n' "$tpl" >"$userdata"
  printf 'instance-id: %s\nlocal-hostname: %s\n' "$name" "$name" >"$metadata"

  sudo qemu-img create -q -f qcow2 -F qcow2 \
    -b "$IMAGE_DIR/$BASE_IMAGE_NAME" "$disk" "${disk_gb}G"

  virt-install \
    --name "$name" \
    --memory "$ram" \
    --vcpus "$vcpus" \
    --cpu host-passthrough \
    --os-variant "$(os_variant)" \
    --import \
    --disk "path=$disk,format=qcow2,bus=virtio" \
    --network "network=$NET_NAME,mac=$mac,model=virtio" \
    --cloud-init "user-data=$userdata,meta-data=$metadata" \
    --graphics none \
    --noautoconsole
}

wait_for_vms() {
  log "Waiting for VMs to get their IP addresses"
  local entry name octet mac i
  for entry in "${VMS[@]}"; do
    IFS=: read -r name octet _ _ _ <<<"$entry"
    mac="$(mac_for "$octet")"
    for i in $(seq 1 60); do
      if virsh net-dhcp-leases "$NET_NAME" | grep -qi "$mac"; then
        printf '   %-10s %s\n' "$name" "$NET_PREFIX.$octet"
        break
      fi
      (( i == 60 )) && warn "$name has no lease yet, check with: virsh console $name"
      sleep 2
    done
  done
}

print_next_steps() {
  cat <<EOF

Done. Connect with:
EOF
  local entry name octet
  for entry in "${VMS[@]}"; do
    IFS=: read -r name octet _ _ _ <<<"$entry"
    echo "   ssh $VM_USER@$NET_PREFIX.$octet    # $name"
  done
  cat <<EOF

Optional, add to ~/.ssh/config:
   Host lab-*
       User $VM_USER
       StrictHostKeyChecking accept-new
EOF
  for entry in "${VMS[@]}"; do
    IFS=: read -r name octet _ _ _ <<<"$entry"
    printf '   Host %s\n       HostName %s\n' "$name" "$NET_PREFIX.$octet"
  done
}

main() {
  preflight
  create_network
  fetch_base_image
  local entry
  for entry in "${VMS[@]}"; do
    IFS=: read -r n o c r d <<<"$entry"
    create_vm "$n" "$o" "$c" "$r" "$d"
  done
  wait_for_vms
  print_next_steps
}

main "$@"
