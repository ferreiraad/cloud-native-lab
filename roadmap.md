# Roadmap

This roadmap tracks the planned phases for the cloud-native-lab repository.
Status markers indicate current progress. Items are subject to change.

## Phase 1: Repository Foundation

**Status:** In Progress

- [x] Repository structure and root configuration
- [x] EditorConfig, gitignore, linting configuration
- [x] Makefile with common targets
- [x] GitHub Actions workflows (markdown lint, shellcheck, YAML lint, Kubernetes validation, Go CI)
- [x] Issue and pull request templates
- [x] Security and contribution documentation
- [x] Kind cluster configuration
- [x] Prerequisite check script
- [x] Initial CKAD lab structure
- [x] Initial Kubernetes general labs
- [x] Documentation templates and cheatsheets
- [ ] Complete CKAD lab stubs for all sub-domains

## Phase 2: CKAD Preparation

**Status:** Planned

- [ ] Application Design and Build exercises (multi-container, init containers, volumes, Jobs, CronJobs)
- [ ] Application Deployment exercises (rolling updates, blue/green, Helm)
- [ ] Application Observability and Maintenance (probes, debugging, logging)
- [ ] Application Environment, Configuration and Security (ConfigMaps, Secrets, SecurityContexts, ServiceAccounts)
- [ ] Services and Networking (Services, Ingress, NetworkPolicy)
- [ ] Timed exercises (imperative command practice)
- [ ] Mock exam scenarios
- [ ] Exam strategy and cheatsheet

## Phase 3: CKA Preparation

**Status:** Planned

- [ ] Cluster architecture overview
- [ ] Cluster installation and configuration (kubeadm)
- [ ] Cluster maintenance (upgrades, backups)
- [ ] Networking (CNI, CoreDNS, kube-proxy)
- [ ] Storage (PV, PVC, storage classes, dynamic provisioning)
- [ ] Troubleshooting (node, workload, network debugging)
- [ ] Security basics (RBAC, certificates, kubeconfig)

## Phase 4: Go and Kubernetes APIs

**Status:** Planned

- [ ] client-go basics (list, watch, informers)
- [ ] Work queues
- [ ] Controller pattern
- [ ] Admission webhooks (validating and mutating)
- [ ] Metrics exporters (Prometheus client)
- [ ] CLI utilities using cobra/urfave

## Phase 5: Operators and Custom Resources

**Status:** Planned

- [ ] Custom Resource Definitions (CRDs)
- [ ] Reconciliation loop pattern
- [ ] Status subresources
- [ ] Finalisers
- [ ] Leader election
- [ ] Controller testing (envtest)
- [ ] Packaging and release process
- [ ] Operator lifecycle (OLM basics)

## Phase 6: GitOps, Observability and Security

**Status:** Planned

- [ ] Argo CD installation and application management
- [ ] Flux CD installation and kustomization
- [ ] GitOps repository patterns
- [ ] Prometheus and Grafana stack
- [ ] OpenTelemetry collector and SDK
- [ ] Policy as code (OPA/Gatekeeper, Kyverno)
- [ ] Supply-chain security (Cosign, SBOM, Syft)
- [ ] Runtime security (Falco)

## Phase 7: CKS Preparation

**Status:** Planned

- [ ] Cluster hardening
- [ ] System hardening
- [ ] Minimise microservice vulnerabilities
- [ ] Supply chain security
- [ ] Monitoring, logging and runtime security
- [ ] Mock exam scenarios

---

> Items marked `[x]` are complete. Items marked `[ ]` are planned or in progress.
> This roadmap evolves with the repository. Check individual directory READMEs for current status.
