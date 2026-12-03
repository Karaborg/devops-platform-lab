# 07 · Kubernetes platform

**Goal:** go from three empty VMs to a production-like Kubernetes platform myself, then run my usual Helm / ArgoCD / Terraform workflow on top of it.

**Starting point:** 🟡 Strong at the application layer (Helm charts, ArgoCD applications via Terraform, HPA / PDB / resources, kubectl debugging). Never provisioned or operated the cluster itself: clusters, node pools, namespaces and access were always prepared by a platform team.

## Build (in this order)

- [ ] Host prep on all nodes: swap off, kernel modules, sysctl, containerd, SELinux and firewalld rules for Kubernetes.
- [ ] `kubeadm init` on `lab-cp1`, join `lab-w1` and `lab-w2`.
- [ ] **CNI:** Cilium. Understand pod / service CIDRs and how traffic flows between nodes.
- [ ] **Ingress:** ingress-nginx, exposed through HAProxy from module 02.
- [ ] **Certificates:** cert-manager with the private CA from module 02.
- [ ] **Storage:** local-path provisioner, StorageClass, PVC lifecycle.
- [ ] **RBAC:** create a restricted namespace user and a kubeconfig for it (the access I normally receive, now created by me).
- [ ] **NetworkPolicy:** default deny per namespace, then allow only what is needed.
- [ ] **ArgoCD:** install and manage it myself; Applications via Terraform.
- [ ] **Secrets:** external-secrets reading from Vault (module 05).
- [ ] Observability for the cluster itself: kube-prometheus-stack.

## Day-2 operations

- [ ] **Upgrade** the cluster one minor version with `kubeadm upgrade`.
- [ ] **etcd backup and restore**, then prove the restore worked.
- [ ] Rotate certificates; check expiry with `kubeadm certs check-expiration`.

## Break and fix

- [ ] Node `NotReady` (stop kubelet / containerd, fill the disk) → debug from the node.
- [ ] Pods can't reach each other across nodes → CNI / firewall.
- [ ] DNS inside the cluster fails → CoreDNS.
- [ ] Lose the control plane → restore from etcd backup.

## Notes

## Interview story
