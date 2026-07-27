# list-pods — Kubernetes Pod Lister

A small Go CLI tool that uses the Kubernetes Go client (client-go) to
list Pods in a namespace and display their name, phase, and node.

## Usage

```bash
# List Pods in the default namespace
go run main.go

# List Pods in a specific namespace
go run main.go --namespace kube-system

# List Pods across all namespaces
go run main.go --namespace ""

# Use a specific kubeconfig
go run main.go --kubeconfig /path/to/kubeconfig --namespace default
```

## Building

```bash
make build
# Binary: ./bin/list-pods
```

## Running Tests

```bash
make test
```

## Prerequisites

- Go ≥ 1.22
- A running Kubernetes cluster
- A valid kubeconfig (the tool uses `~/.kube/config` by default)

## Output

```text
NAMESPACE       NAME                                    PHASE     NODE
default         nginx-deployment-7d4f8d9b9c-abc12       Running   worker-1
default         nginx-deployment-7d4f8d9b9c-def34       Running   worker-2
kube-system     coredns-787d4945fb-gh567                Running   control-plane
```

## Flags

| Flag          | Default           | Description                  |
|---------------|-------------------|------------------------------|
| `--namespace` | `default`         | Namespace to list Pods from  |
| `--kubeconfig`| `~/.kube/config`  | Path to kubeconfig file      |

## Key Concepts

- Uses `k8s.io/client-go` for Kubernetes API access
- Reads the active kubeconfig using `clientcmd.BuildConfigFromFlags`
- Lists Pods using the typed clientset
- Displays formatted output with tabwriter

## Notes

This example intentionally avoids unnecessary abstractions to keep the code clear.
