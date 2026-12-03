#cloud-config
# Minimal on purpose: everything else is done by hand in module 01,
# then automated with Ansible in module 03.
hostname: __HOSTNAME__
fqdn: __HOSTNAME__.lab.local
timezone: __TIMEZONE__

users:
  - name: __VM_USER__
    groups: [wheel]
    sudo: "ALL=(ALL) NOPASSWD:ALL"
    shell: /bin/bash
    lock_passwd: true
    ssh_authorized_keys:
      - __SSH_PUBKEY__

ssh_pwauth: false
disable_root: true
package_update: false
