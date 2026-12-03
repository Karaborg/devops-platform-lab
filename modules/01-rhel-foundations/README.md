# 01 · RHEL foundations

**Goal:** be comfortable administering RHEL-family hosts the way they run in regulated environments: SELinux enforcing, a host firewall, packages and services managed the RHEL way.

**Starting point:** ❌ Used Oracle Linux / Amazon Linux hosts, but never worked with SELinux, firewalld or dnf directly.

All exercises run on `lab-cp1` unless noted. Snapshot first: `virsh snapshot-create-as lab-cp1 m01-start`.

## Build

- [ ] **Packages (dnf):** search, install, remove, `dnf history` and `dnf history undo`, repo files in `/etc/yum.repos.d`, enable EPEL, `dnf provides` to find which package owns a file.
- [ ] **Services (systemd):** install Nginx, enable and start it, read `systemctl status` and `journalctl -u`, write a small custom unit file for a script.
- [ ] **Firewall (firewalld):** zones, `--list-all`, open a service vs. a port, `--permanent` vs. runtime, rich rule allowing a port only from one IP.
- [ ] **SELinux basics:** `getenforce`, `sestatus`, file contexts with `ls -Z`, process contexts with `ps -Z`, booleans with `getsebool -a`.
- [ ] **Users and sudo:** groups, `/etc/sudoers.d`, lock an account.
- [ ] **Storage:** add a second virtual disk, partition, LVM (PV → VG → LV), XFS, mount via `/etc/fstab`, grow the LV online.

## Break and fix

Each one should be debugged from the evidence, not by guessing.

- [ ] Move Nginx to port **8081** → it fails to start. Find the denial in `/var/log/audit/audit.log` with `ausearch -m AVC -ts recent`, explain it with `audit2why`, fix it with `semanage port`.
- [ ] Serve a site from `/srv/site` → 403. Find out why (`ls -Z`), fix with `semanage fcontext` + `restorecon`. Explain why `chcon` alone is the wrong fix.
- [ ] Let Nginx proxy to a backend → blocked. Find and set the right boolean (`httpd_can_network_connect`).
- [ ] Service reachable locally but not from `lab-w1` → firewalld. Fix it permanently.
- [ ] Fill the root filesystem → find what's using the space (`du`, `df -i`, deleted-but-open files with `lsof +L1`).
- [ ] Never: `setenforce 0` as a "fix". Write down why.

## Notes

_What I did, what broke, how I fixed it, commands worth remembering._

## Interview story

_One short paragraph I can tell: the problem, how I debugged it, what I learned._
