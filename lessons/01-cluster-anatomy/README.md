# 01 · Anatomy of a cluster

**Goal:** know what actually runs inside a cluster, where it runs, and what happens when one piece stops.

## Briefing

A cluster has two kinds of machines.

**Control plane: the brain**

| Component | Job | Analogy |
|---|---|---|
| **kube-apiserver** | The only front door. kubectl, ArgoCD, kubelets: everyone talks to the API server and nothing else. | Reception desk |
| **etcd** | Key-value database holding the whole cluster state: every Deployment, Pod, Secret. Only the API server talks to it. | The archive |
| **kube-scheduler** | Picks a node for every new Pod that has none yet. | Seating planner |
| **kube-controller-manager** | Runs control loops: "desired 3 replicas, I see 2, create one". | Supervisors |

**Worker nodes: the muscle** (the control plane node has these too)

| Component | Job |
|---|---|
| **kubelet** | Agent on every node. Asks the API server "which Pods should run on me?" and makes it so. Runs as a normal service on the host, **not** as a Pod. |
| **container runtime** (containerd) | Actually starts the containers when kubelet asks. |
| **kube-proxy** | Turns Services into network rules on the node. |

**Add-ons** that make it usable: a **CNI** (pod networking, lesson 02) and **CoreDNS** (service names → IPs).

One trick to understand: the control plane components themselves run as Pods, but who starts them before the API server exists? The **kubelet** does, from YAML files in a folder on the node: `/etc/kubernetes/manifests`. These are **static pods**. Drop a file in that folder and kubelet runs it; remove it and kubelet stops it.

In a managed cluster (EKS, AKS, GKE) the control plane is hidden from you: you get an API server URL and a kubeconfig. Here everything is visible.

## Guided

1. Write a kind config file at `cluster/kind-config.yaml` in this repo with **one control-plane and two worker** nodes. Look up the format in the kind docs ("Configuration" → "Nodes"). It's about 6 lines.

2. Create the cluster from it:
   ```bash
   kind create cluster --name lab --config cluster/kind-config.yaml
   kubectl get nodes -o wide
   ```
   Which IPs do the nodes have? Where do they come from?

3. Look at the system Pods:
   ```bash
   kubectl get pods -n kube-system -o wide
   ```
   Match every Pod to a row in the briefing tables. Which ones run on **every** node, which only on the control plane? Why?

4. Go **inside** the control plane node. It's a container, so:
   ```bash
   podman exec -it lab-control-plane bash
   ```
   From inside, investigate:
   ```bash
   ls /etc/kubernetes/manifests      # static pods
   systemctl status kubelet          # kubelet is a service, not a Pod
   crictl ps                         # containers as containerd sees them
   ls /etc/kubernetes/pki            # the cluster's certificates
   ```
   Open `kube-apiserver.yaml` in the manifests folder. Find the flag that tells it where etcd is.

5. Back on your host, look at how kubectl found the cluster:
   ```bash
   kubectl config view --minify
   ```
   What does it contain? How does the API server know who you are?

## Case

> **CASE-01 · New deployments are stuck**
> Developers report: "Since this morning, new deployments never start. Existing apps are fine."
> **Setup (do this, then forget how you did it):**
> ```bash
> podman exec lab-control-plane mv /etc/kubernetes/manifests/kube-scheduler.yaml /root/
> kubectl create deployment web --image=nginx --replicas=2
> ```
> **Done when:** the `web` Pods are `Running`, and you can explain in two sentences *why* existing apps kept working while new ones didn't.

Pretend you don't know what was broken. Start from the symptom.

<details>
<summary>Hint 1: direction</summary>

What state are the new Pods in? `kubectl describe` one of them and read the **Events** at the bottom. What's missing from the events compared to a healthy Pod?
</details>

<details>
<summary>Hint 2: which component</summary>

Which component from the briefing is responsible for the step that never happened? Is it running? Look in `kube-system`.
</details>

<details>
<summary>Hint 3: how it's started</summary>

That component is a static pod. Where does kubelet read static pod definitions from?
</details>

## Review

Answer these out loud, like in an interview:

1. A developer runs `kubectl apply -f deployment.yaml`. Walk through every component involved until the container runs.
2. etcd is down. What still works and what doesn't?
3. Why is the kubelet not a Pod?
4. Which component would you suspect if Pods are created but stay `Pending`? If they are scheduled but stay `ContainerCreating`?
