# k3d

[k3d](https://k3d.io/) creates k3s clusters inside Docker. It is a lightweight alternative
to Kind and Minikube.

## Quick Start

```bash
k3d cluster create cloud-native-lab --agents 2
kubectl get nodes
```

## Deleting

```bash
k3d cluster delete cloud-native-lab
```

> This repository uses Kind as the default cluster. k3d examples will be added
> for specific labs that benefit from k3s features.
