# Minikube

[Minikube](https://minikube.sigs.k8s.io/) is an alternative for running Kubernetes locally.

## Quick Start

```bash
minikube start --driver=docker --cpus=4 --memory=8192
kubectl get nodes
```

## Stopping and Deleting

```bash
minikube stop
minikube delete
```

> This repository uses Kind as the default cluster. Minikube examples will be
> added for specific labs that benefit from Minikube features.
