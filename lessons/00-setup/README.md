# 00 · Setup

**Goal:** the tools installed in user space, and an empty test cluster that starts and deletes cleanly.

## Briefing

| Tool | What it is |
|---|---|
| **Podman** | Runs containers, like Docker. Already on the host. |
| **kind** | "Kubernetes in Docker": every Kubernetes node is one container. A 3-node cluster = 3 containers. |
| **kubectl** | The Kubernetes CLI. |
| **helm** | Package manager for Kubernetes. |
| **cilium-cli** | Used in lesson 02. |
| **k9s** | Optional terminal UI for watching a cluster. |

All of them are installed with Homebrew under `/home/linuxbrew`, so nothing is added to the operating system. `brew uninstall` removes them.

kind normally talks to Docker. To use Podman instead, it reads an environment variable: `KIND_EXPERIMENTAL_PROVIDER=podman`.

## Guided

1. Install the tools:
   ```bash
   brew install kind kubernetes-cli helm cilium-cli k9s
   kind version && kubectl version --client && helm version
   ```
2. Tell kind to use Podman, permanently for your shell:
   ```bash
   echo 'export KIND_EXPERIMENTAL_PROVIDER=podman' >> ~/.bashrc
   source ~/.bashrc
   ```
3. Smoke test: create a throw-away single-node cluster, look at it, delete it.
   ```bash
   kind create cluster --name smoke
   kubectl get nodes
   podman ps            # the node is just a container
   kind delete cluster --name smoke
   podman ps            # gone
   ```

If step 3 fails, don't fix it blindly. That is the case below.

## Case

> **CASE-00 · The smoke cluster does not start**
> *(only if step 3 failed)*
> **Done when:** `kind create cluster --name smoke` succeeds and `kubectl get nodes` shows one `Ready` node.

Read the error from the top. Decide which layer it comes from: kind itself, Podman, or the host (kernel / cgroups / permissions).

<details>
<summary>Hint 1: direction</summary>

Rootless Podman runs containers as your user, not root. A Kubernetes node needs to manage cgroups (CPU / memory limits) and iptables rules. Errors about **cgroup**, **delegation** or **iptables** mean the host doesn't give your user enough rights for that.
</details>

<details>
<summary>Hint 2: where to read</summary>

The kind documentation has a page called **"Running kind with Rootless Docker / Podman"**. Compare what it requires with what your host has.
</details>

## Review

- What is a "node" in kind, physically?
- Why does deleting the cluster leave the host clean?
- What can't kind simulate compared to real servers?
