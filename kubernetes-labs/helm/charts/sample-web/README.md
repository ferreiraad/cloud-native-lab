# sample-web Helm Chart

A simple Helm chart for deploying an nginx web server.

## Installation

```bash
# From the chart directory
helm install my-web ./kubernetes-labs/helm/charts/sample-web

# With custom values
helm install my-web ./kubernetes-labs/helm/charts/sample-web   --set replicaCount=3   --set image.tag=1.27-alpine

# In a specific namespace
helm install my-web ./kubernetes-labs/helm/charts/sample-web   --namespace helm-lab   --create-namespace
```

## Linting

```bash
helm lint ./kubernetes-labs/helm/charts/sample-web
```

## Upgrading

```bash
helm upgrade my-web ./kubernetes-labs/helm/charts/sample-web   --set image.tag=1.27-alpine
```

## Uninstalling

```bash
helm uninstall my-web
helm uninstall my-web --namespace helm-lab
```

## Values

| Parameter             | Description                     | Default         |
|-----------------------|---------------------------------|-----------------|
| `replicaCount`        | Number of replicas               | `2`             |
| `image.repository`    | Image repository                 | `nginx`         |
| `image.tag`           | Image tag                        | `1.27-alpine`   |
| `service.type`        | Service type                     | `ClusterIP`     |
| `service.port`        | Service port                     | `80`            |
| `resources.requests`  | Resource requests                | See values.yaml |
| `resources.limits`    | Resource limits                  | See values.yaml |
