# 04 · Azure DevOps

**Goal:** build the same kind of delivery pipeline I build in Jenkins, in Azure Pipelines YAML, and understand how its concepts map.

**Starting point:** ❌ Never used Azure DevOps. Strong Jenkins background (parametric, centralised deployment pipelines).

## Build

- [ ] Free Azure DevOps organisation and project; Azure Repos or GitHub as the source.
- [ ] **Self-hosted agent** on a lab VM (agent pool, running as a systemd service).
- [ ] Multi-stage YAML pipeline: **build → test → scan → deploy-test → deploy-prod**.
- [ ] Templates (`template:` for steps / jobs / stages) and parameters, to avoid copy-paste.
- [ ] Variable groups and secret variables; never print secrets in logs.
- [ ] **Environments** with **approvals and checks** in front of prod.
- [ ] Deploy stage that runs the Ansible playbooks from module 03 against the lab.

## Jenkins → Azure Pipelines map

| Jenkins | Azure Pipelines |
|---|---|
| Jenkinsfile | `azure-pipelines.yml` |
| agent / node label | pool / demands |
| stage / steps | stages / jobs / steps |
| shared library | templates |
| parameters | runtime parameters |
| credentials | service connections, secret variables, variable groups |
| input step | environment approvals |

_Fill in the differences I actually hit._

## Notes

## Interview story
