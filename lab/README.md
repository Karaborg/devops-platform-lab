# Lab environment

Three Rocky Linux 9 VMs on an isolated libvirt NAT network, created from the official cloud image with cloud-init.

| VM | IP | Default size |
|---|---|---|
| lab-cp1 | 192.168.100.11 | 2 vCPU, 4 GB RAM, 20 GB disk |
| lab-w1 | 192.168.100.12 | 2 vCPU, 4 GB RAM, 20 GB disk |
| lab-w2 | 192.168.100.13 | 2 vCPU, 4 GB RAM, 20 GB disk |

Sizes, IPs and paths are in [config.env](config.env).

## Prerequisites

- A Linux host with KVM, libvirt, `virt-install` and `qemu-img`.
  On Bazzite: `ujust setup-virtualization`, then reboot.
- Your user can reach `qemu:///system` (member of the `libvirt` group).
- An SSH key: `ssh-keygen -t ed25519` if you don't have one.

## Usage

```bash
cd lab
chmod +x create-vms.sh destroy-vms.sh
./create-vms.sh            # network + base image + VMs (idempotent)
ssh lab@192.168.100.11

./destroy-vms.sh           # remove VMs, keep network and base image
./destroy-vms.sh --all     # remove everything
```

## Useful commands

```bash
export LIBVIRT_DEFAULT_URI=qemu:///system
virsh list --all                  # VM state
virsh net-dhcp-leases labnet      # who got which IP
virsh console lab-cp1             # serial console (exit: Ctrl+])
virsh snapshot-create-as lab-cp1 clean-install   # snapshot before breaking things
virsh snapshot-revert lab-cp1 clean-install
```

Take a snapshot before every "break it" exercise.
