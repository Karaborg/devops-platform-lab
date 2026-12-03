# Skill matrix

Requirements are taken from DevOps / SRE / platform job postings I am targeting. The status shows where I started, before this lab.

✅ comfortable · 🟡 partial · ❌ new

## Already comfortable

| Skill | Notes |
|---|---|
| Docker | Multi-arch builds, registries, image vulnerability triage |
| Prometheus / Grafana | Dashboards, alerting, exporters, Grafana as code (Terraform) |
| Logging (ELK, Loki, OpenSearch) | Several integrations end to end |
| Tracing / profiling | Tempo, Pyroscope, OpenTelemetry Java agent |
| Bash / Python | Day-to-day automation |
| CI/CD with Jenkins | Parametric, centralised deployment pipelines |
| Kubernetes application layer | Helm charts, ArgoCD (apps via Terraform), HPA, PDB, resources, kubectl debugging |
| Production incidents and RCA | Incident handling and written root-cause analyses |

## Gaps this lab closes

| Requirement | Status | What is missing | Module |
|---|---|---|---|
| Strong Linux administration, RHEL-based | ❌ | SELinux, firewalld, dnf, RHEL conventions | 01 |
| Networking and infrastructure knowledge | ❌ | Subnets, routing, DNS, TLS, load balancers, packet-level debugging | 02 |
| Ansible | 🟡 | Roles, inventories, Vault, idempotency, rolling / canary deploys with `serial` | 03 |
| Azure DevOps, Azure Pipelines | ❌ | YAML multi-stage pipelines, environments and approvals, agents, service connections | 04 |
| Secure software delivery | 🟡 | Secrets management, scanning gates, SBOM, image signing | 05 |
| Disaster recovery readiness | 🟡 | Designing and running failover myself, RTO / RPO measurement, runbooks | 06 |
| Kubernetes platform | 🟡 | Cluster provisioning, CNI, ingress, RBAC, storage, upgrades, etcd backup, node troubleshooting | 07 |
