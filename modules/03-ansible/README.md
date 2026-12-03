# 03 · Ansible

**Goal:** turn everything built by hand in modules 01 and 02 into clean, idempotent, reusable Ansible code, and deploy an app safely with rolling and canary releases.

**Starting point:** 🟡 Used Ansible operationally on servers (certificate renewal, deploy scripts, health checks). Never structured it as roles or built a canary deployment with it.

## Build

- [ ] Inventory with groups and `group_vars` / `host_vars`, plus `ansible.cfg`.
- [ ] Roles with `ansible-galaxy init`: `common` (users, packages, SELinux, firewalld), `nginx`, `haproxy`.
- [ ] Handlers, templates (Jinja2), tags, `--check --diff`.
- [ ] Prove idempotency: second run must report `changed=0`.
- [ ] Secrets with **Ansible Vault** (vault IDs, `--ask-vault-pass` vs. password file kept out of git).
- [ ] Lint with `ansible-lint`; test a role with Molecule.

## Safe deployments

- [ ] **Rolling deploy:** `serial: 1`, take the node out of HAProxy, deploy, health-check, put it back, `max_fail_percentage`.
- [ ] **Canary:** deploy a new version to one node only, shift a small share of traffic with HAProxy weights, check error rate, then roll out to the rest or roll back automatically.
- [ ] **Rollback** playbook that restores the previous version.

## Break and fix

- [ ] A task that always reports `changed` → make it idempotent.
- [ ] Health check fails mid-rollout → play must stop and leave the rest on the old version.

## Notes

## Interview story
