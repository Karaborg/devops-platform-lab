# devops-platform-lab

A hands-on playground for building and operating a Kubernetes **platform** from an empty cluster up: networking, ingress, certificates, storage, access control, GitOps, secrets, observability and day-2 operations.

## How lessons work

Every lesson follows the same loop:

1. **Briefing:** what the component is, why it exists, how to think about it.
2. **Guided:** build it step by step.
3. **Case:** a ticket-style problem to solve independently (hints are folded away).
4. **Review:** questions to check understanding.

## Setup

Everything runs locally with [kind](https://kind.sigs.k8s.io/) (Kubernetes in containers) on Podman, so the host stays clean: `kind delete cluster` removes everything. See [lessons/00-setup](lessons/00-setup/).

The last phase moves to real VMs for what kind cannot simulate (node provisioning with kubeadm).

## Roadmap

**Phase 1: Cluster foundations**
- [ ] [00 · Setup](lessons/00-setup/)
- [ ] [01 · Anatomy of a cluster](lessons/01-cluster-anatomy/)
- [ ] [02 · Pod networking with a CNI (Cilium)](lessons/02-cni/)
- [ ] [03 · Ingress and TLS (ingress-nginx, cert-manager)](lessons/03-ingress-tls/)
- [ ] [04 · Storage](lessons/04-storage/)

**Phase 2: Running it as a platform**
- [ ] [05 · Multi-tenancy and RBAC](lessons/05-rbac/)
- [ ] [06 · NetworkPolicy](lessons/06-networkpolicy/)
- [ ] [07 · GitOps platform with ArgoCD](lessons/07-gitops/)
- [ ] [08 · Secrets management](lessons/08-secrets/)
- [ ] [09 · Cluster observability](lessons/09-observability/)
- [ ] [10 · Day-2: etcd backup and restore, certificates](lessons/10-day2/)

**Phase 3: Real nodes**
- [ ] [11 · kubeadm on VMs: provisioning, joining, upgrading](lessons/11-kubeadm/)
