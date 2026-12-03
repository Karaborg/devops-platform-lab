#!/usr/bin/env bash
# Removes the lab VMs and their disks.
#   ./destroy-vms.sh          remove VMs only (keeps network and base image)
#   ./destroy-vms.sh --all    also remove the network and the base image
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=config.env
source "$SCRIPT_DIR/config.env"
export LIBVIRT_DEFAULT_URI="$LIBVIRT_URI"

ALL=false
[[ "${1:-}" == "--all" ]] && ALL=true

for entry in "${VMS[@]}"; do
  IFS=: read -r name _ _ _ _ <<<"$entry"
  if virsh dominfo "$name" >/dev/null 2>&1; then
    echo "==> Removing $name"
    virsh destroy "$name" >/dev/null 2>&1 || true
    virsh undefine "$name" --nvram >/dev/null 2>&1 || virsh undefine "$name" >/dev/null
  fi
  sudo rm -f "$IMAGE_DIR/$name.qcow2"
  rm -rf "$SCRIPT_DIR/.generated/$name"
done

if $ALL; then
  if virsh net-info "$NET_NAME" >/dev/null 2>&1; then
    echo "==> Removing network $NET_NAME"
    virsh net-destroy "$NET_NAME" >/dev/null 2>&1 || true
    virsh net-undefine "$NET_NAME" >/dev/null
  fi
  echo "==> Removing base image"
  sudo rm -f "$IMAGE_DIR/$BASE_IMAGE_NAME"
  sudo rmdir "$IMAGE_DIR" 2>/dev/null || true
  rm -rf "$SCRIPT_DIR/.generated"
fi

echo "Done."
