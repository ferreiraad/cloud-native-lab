# GitOps Labs

Hands-on exercises for GitOps practices using Argo CD and Flux.

## What Is GitOps?

GitOps is an operational framework that applies DevOps practices to infrastructure
and application delivery. The core principles are:

1. **Desired state in Git**: All configuration is declarative and stored in Git
2. **Single source of truth**: Git is the authoritative source for cluster state
3. **Automated reconciliation**: A GitOps agent continuously reconciles actual state with desired state
4. **Pull-based deployment**: The agent pulls changes from Git, rather than having CI push to the cluster

## Key Concepts

### Desired State

Everything that should exist in the cluster is defined declaratively in Git as YAML.
The GitOps agent ensures the cluster matches this state at all times.

### Reconciliation

The GitOps agent periodically polls Git for changes and applies them to the cluster.
If someone manually changes a resource in the cluster, the agent reverts the change.

### Pull-Based Deployment

Traditional CI/CD pushes changes to the cluster using credentials.
GitOps uses pull-based deployment: the agent in the cluster pulls from Git.
This means the cluster network does not need to be externally accessible.

### Environment Promotion

Changes flow between environments (development → staging → production) by
updating Git branches or directories that correspond to each environment.

### Repository Structure Patterns

Common patterns:

- **Mono-repo**: all environments in one repository
- **Multi-repo**: separate repositories for each environment or application
- **App-of-apps**: a parent Argo CD Application manages child Applications

### Drift Detection

GitOps tools detect and alert when the cluster state diverges from the desired state in Git.

## Tools

### Argo CD

[Argo CD](https://argo-cd.readthedocs.io/) is a CNCF graduated GitOps tool for Kubernetes.

```bash
# Install Argo CD (see argocd/ directory for instructions)
kubectl create namespace argocd
kubectl apply -n argocd -f https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/install.yaml
```

### Flux CD

[Flux](https://fluxcd.io/) is a CNCF graduated GitOps toolkit for Kubernetes.

```bash
# Install Flux CLI
flux install
flux check
```

## Secrets Considerations

Secrets in GitOps require special handling because Git should not contain unencrypted secrets.

Options:
- **Sealed Secrets** (Bitnami): encrypt secrets with a cluster-specific key before committing
- **External Secrets Operator**: sync secrets from an external secret manager (Vault, AWS, GCP)
- **SOPS**: encrypt files with GPG, age, or cloud KMS

> Do not commit unencrypted secrets to Git, even in private repositories.

## Directories

| Directory                                   | Description                    |
|---------------------------------------------|-------------------------------|
| [argocd/](argocd/)                          | Argo CD examples               |
| [flux/](flux/)                              | Flux examples                  |
| [repository-patterns/](repository-patterns/) | Mono-repo and multi-repo patterns |
| [promotion-strategies/](promotion-strategies/) | Environment promotion examples |
