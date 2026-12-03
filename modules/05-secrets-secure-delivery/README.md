# 05 · Secrets and secure delivery

**Goal:** no secrets in code or pipelines, and a delivery pipeline that refuses to ship known-vulnerable or unsigned artifacts.

**Starting point:** 🟡 Triaged CVEs and image findings, but never ran a secrets manager or built security gates into a pipeline.

## Build

- [ ] **HashiCorp Vault** on a lab VM: init / unseal, KV v2, policies, AppRole auth.
- [ ] Ansible reads secrets from Vault instead of Ansible Vault files.
- [ ] Pipeline fetches short-lived secrets from Vault at run time.
- [ ] **Scanning gates:** Trivy for images and IaC, secret scanning (gitleaks) on every push; fail the build on critical findings.
- [ ] **SBOM** generation (Syft / Trivy) stored as a build artifact.
- [ ] **Image signing** with cosign; verify the signature before deploy.

## Break and fix

- [ ] Commit a fake secret → gitleaks must catch it; then remove it from history properly.
- [ ] Push an image with a known critical CVE → pipeline must block it.
- [ ] Vault sealed after a restart → recover.

## Notes

## Interview story
