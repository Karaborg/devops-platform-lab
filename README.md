# devops-platform-lab

A hands-on home lab where I close the gaps between what I do day to day as a DevOps engineer and what platform / SRE roles ask for.

I already work comfortably at the **application layer**: Helm charts, GitOps deployments with ArgoCD, Terraform, Jenkins pipelines, autoscaling and HA tuning, and observability with Prometheus, Grafana, Loki, Tempo and the ELK stack. This lab is about the layers **underneath** that: the Linux hosts, the network, the CI/CD platform, secrets, disaster recovery, and the Kubernetes platform itself, built from empty VMs.

Every module follows the same loop:

1. **Build it** by hand first, so I understand each moving part.
2. **Break it** on purpose and debug it with real tools.
3. **Automate it** (Ansible / pipelines) so it is repeatable.
4. **Write it down**: what I did, what broke, how I fixed it.

## Skill matrix

The full matrix with target requirements is in [docs/skill-matrix.md](docs/skill-matrix.md).

| Area | Starting point | Module |
|---|---|---|
| RHEL administration (SELinux, firewalld, dnf, systemd) | ❌ New | [01](modules/01-rhel-foundations/) |
| Networking (subnets, routing, DNS, TLS, load balancing) | ❌ New | [02](modules/02-networking/) |
| Ansible (roles, Vault, rolling / canary deploys) | 🟡 Operational use | [03](modules/03-ansible/) |
| Azure DevOps / Azure Pipelines | ❌ New (strong Jenkins background) | [04](modules/04-azure-devops/) |
| Secrets management and secure delivery | ❌ New | [05](modules/05-secrets-secure-delivery/) |
| Disaster recovery (failover, RTO / RPO, runbooks) | 🟡 Took part in drills | [06](modules/06-disaster-recovery/) |
| Kubernetes platform (kubeadm, CNI, ingress, RBAC, upgrades, etcd) | 🟡 Application layer only | [07](modules/07-kubernetes-platform/) |

## Lab topology

Everything runs on a single Linux workstation with KVM / libvirt, on an isolated network:

```
                 host (Fedora-based, libvirt)
                            │
              labnet 192.168.100.0/24 (NAT)
       ┌────────────────────┼────────────────────┐
  lab-cp1 .11          lab-w1 .12           lab-w2 .13
  Rocky Linux 9        Rocky Linux 9        Rocky Linux 9
```

Rocky Linux is a binary-compatible rebuild of RHEL, so what I practise here carries over to RHEL directly. SELinux stays **enforcing** throughout.

To create the VMs, see [lab/README.md](lab/README.md).

## Repository layout

```
lab/        scripts that create and destroy the VMs
docs/       skill matrix and cross-module notes
modules/    one folder per module: goals, exercises, notes, code
```

## Progress

- [ ] 01 RHEL foundations
- [ ] 02 Networking
- [ ] 03 Ansible
- [ ] 04 Azure DevOps
- [ ] 05 Secrets and secure delivery
- [ ] 06 Disaster recovery
- [ ] 07 Kubernetes platform
