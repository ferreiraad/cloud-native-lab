# Go Labs

Go code in this repository is focused on cloud-native and Kubernetes-related tooling.

## Purpose

Go examples in this repository cover:

- **Kubernetes API clients** — using client-go to interact with the Kubernetes API
- **Controllers** — implementing the controller pattern with informers and work queues
- **Operators** — building Operators using controller-runtime or kubebuilder
- **Admission webhooks** — validating and mutating admission webhooks
- **Metrics exporters** — exposing Prometheus metrics from applications
- **CLI utilities** — command-line tools for cloud-native automation using cobra
- **Cloud-native automation** — scripts and tools for managing Kubernetes resources

## Structure

| Directory                                    | Description                            |
|----------------------------------------------|----------------------------------------|
| [fundamentals/](fundamentals/)               | Go language fundamentals               |
| [cli-tools/](cli-tools/)                     | CLI tools using cobra or flag          |
| [concurrency/](concurrency/)                 | Go concurrency patterns                |
| [testing/](testing/)                         | Testing patterns and tools             |
| [kubernetes-client/](kubernetes-client/)     | Kubernetes API client examples         |
| [controllers/](controllers/)                 | Controller pattern examples            |
| [admission-webhooks/](admission-webhooks/)   | Admission webhook examples             |
| [metrics-exporter/](metrics-exporter/)       | Prometheus metrics exporter examples   |
| [operators/](operators/)                     | Operator examples                      |

## Getting Started

```bash
# Prerequisites
go version  # Go ≥ 1.22 required

# Run the list-pods example
cd kubernetes-client/list-pods
go run main.go --namespace default
```

## Go Version Policy

Use Go ≥ 1.22. Each module has its own `go.mod` specifying the minimum version.

## Operators Note

Complete Operator implementations may be extracted into their own dedicated repositories
as they grow. The `operators/` directory here provides foundational examples only.
See [operators/README.md](operators/README.md) for details.
