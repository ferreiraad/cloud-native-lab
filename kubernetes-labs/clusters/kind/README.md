# Kind Cluster Configuration

[Kind (Kubernetes in Docker)](https://kind.sigs.k8s.io/) creates local Kubernetes clusters
using Docker containers as nodes. It is the recommended local environment for this repository.

## Prerequisites

- Docker ≥ 24.x
- Kind ≥ 0.23
- kubectl ≥ 1.29

## Create a Cluster

```bash
# Using the repository Makefile (recommended)
make cluster-create

# Or directly
kind create cluster --name cloud-native-lab --config kind-config.yaml
```

## Delete a Cluster

```bash
make cluster-delete

# Or directly
kind delete cluster --name cloud-native-lab
```

## Cluster Configuration

The default `kind-config.yaml` creates a three-node cluster:

- 1 control-plane node with ingress-ready port mappings
- 2 worker nodes

Port mappings:

| Host Port | Cluster Port | Purpose             |
|-----------|--------------|---------------------|
| 8080      | 80           | HTTP Ingress        |
| 8443      | 443          | HTTPS Ingress       |

## Multi-Node Cluster Example

The default configuration already includes 2 worker nodes.
To add more workers, edit `kind-config.yaml`:

```yaml
nodes:
  - role: control-plane
  - role: worker
  - role: worker
  - role: worker  # Add as many as needed
```

## Network Policies

Kind uses `kindnet` by default, which **does not** enforce NetworkPolicy.

To use NetworkPolicy enforcement, disable the default CNI and install Calico or Cilium:

```yaml
# Add to kind-config.yaml under the cluster spec
networking:
  disableDefaultCNI: true
```

Then install Calico:

```bash
kubectl apply -f https://raw.githubusercontent.com/projectcalico/calico/v3.27.0/manifests/calico.yaml
```

## Useful Commands

```bash
# List all clusters
kind get clusters

# Get kubeconfig
kind get kubeconfig --name cloud-native-lab

# Load a local image into the cluster
kind load docker-image myimage:latest --name cloud-native-lab

# Get cluster nodes
kubectl get nodes
```

## Minikube and k3d

See the [minikube/](../minikube/) and [k3d/](../k3d/) directories for
alternative local cluster configurations.
