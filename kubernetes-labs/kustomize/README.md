# Kustomize

[Kustomize](https://kustomize.io/) provides template-free customisation of Kubernetes YAML.
It uses a base-and-overlay pattern to manage environment-specific variations.

## Structure

```text
kustomize/
├── bases/
│   └── sample-web/       # Base configuration (environment-agnostic)
├── overlays/
│   ├── development/      # Development overlay (1 replica, dev image)
│   └── production/       # Production overlay (3 replicas, prod image, more resources)
└── exercises/
```

## Previewing Output

```bash
# Preview development overlay
kubectl kustomize kubernetes-labs/kustomize/overlays/development

# Preview production overlay
kubectl kustomize kubernetes-labs/kustomize/overlays/production
```

## Applying

```bash
# Apply development overlay
kubectl apply -k kubernetes-labs/kustomize/overlays/development

# Apply production overlay
kubectl apply -k kubernetes-labs/kustomize/overlays/production
```

## What Changes Between Overlays

| Setting         | Development   | Production       |
|-----------------|---------------|------------------|
| Namespace       | kustomize-dev | kustomize-prod   |
| Replicas        | 1             | 3                |
| Image tag       | 1.27-alpine   | 1.26-alpine      |
| CPU request     | 50m           | 100m             |
| Memory request  | 64Mi          | 128Mi            |
| Label           | env=development | env=production |

> **Note:** These are example values for demonstration purposes only.
> Do not use production values directly from this repository.
