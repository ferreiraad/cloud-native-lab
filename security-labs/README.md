# Security Labs

Hands-on exercises for cloud-native security practices.

## Overview

Security in cloud-native environments spans multiple layers:

- Container image security
- Kubernetes cluster hardening
- Runtime security
- Supply chain security
- Secrets management
- Policy as code

## Directories

| Directory                                       | Topics                                        |
|-------------------------------------------------|-----------------------------------------------|
| [kubernetes-security/](kubernetes-security/)    | RBAC, network policies, pod security          |
| [image-scanning/](image-scanning/)              | Trivy, Grype, Docker Scout                    |
| [software-supply-chain/](software-supply-chain/) | Cosign, SBOM, Syft, Sigstore                 |
| [policy-as-code/](policy-as-code/)              | OPA/Gatekeeper, Kyverno                       |
| [secrets-management/](secrets-management/)      | Vault, External Secrets, Sealed Secrets       |
| [runtime-security/](runtime-security/)          | Falco, seccomp, AppArmor                      |
| [threat-modelling/](threat-modelling/)          | Threat modelling for Kubernetes               |

## Security Principles

### Least Privilege

Every component should have only the permissions it needs:

```yaml
# Minimal ServiceAccount with no automounted token
apiVersion: v1
kind: ServiceAccount
metadata:
  name: minimal-sa
automountServiceAccountToken: false
```

### RBAC

Avoid using `cluster-admin`. Create specific Roles and RoleBindings:

```yaml
apiVersion: rbac.authorization.k8s.io/v1
kind: Role
metadata:
  name: pod-reader
  namespace: default
rules:
  - apiGroups: [""]
    resources: ["pods"]
    verbs: ["get", "list", "watch"]
```

### Non-Root Containers

```yaml
securityContext:
  runAsNonRoot: true
  runAsUser: 1000
  allowPrivilegeEscalation: false
  capabilities:
    drop:
      - ALL
```

### Read-Only Root Filesystem

```yaml
securityContext:
  readOnlyRootFilesystem: true
```

Mount writable volumes for directories that need write access (e.g., `/tmp`).

### Resource Limits

Always set resource requests and limits to prevent resource exhaustion:

```yaml
resources:
  requests:
    cpu: 50m
    memory: 64Mi
  limits:
    cpu: 200m
    memory: 256Mi
```

### Supply-Chain Security

- Sign container images with Cosign
- Generate and verify SBOMs (Software Bill of Materials)
- Scan images for vulnerabilities before deployment
- Use Sigstore for keyless signing

### Image Scanning

```bash
# Scan with Trivy
trivy image nginx:1.27-alpine

# Scan with Grype
grype nginx:1.27-alpine
```

### Runtime Security with Falco

[Falco](https://falco.org/) detects unexpected behaviour in containers at runtime
by monitoring system calls.

> Security examples in this repository use safe defaults.
> All Pods follow the manifests in [../kubernetes-labs/security/](../kubernetes-labs/security/).
