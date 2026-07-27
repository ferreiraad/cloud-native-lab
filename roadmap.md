# Roadmap

This roadmap tracks the planned phases for the cloud-native-lab repository.
Status markers indicate current progress. Items are subject to change.

## Phase 1: Repository and Kubestronaut Foundation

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
- [x] Central Kubestronaut learning path
- [x] KCNA and KCSA track foundations
- [x] Accessible Kubestronaut journey diagram
- [ ] Complete CKAD lab stubs for all sub-domains

## Phase 2: KCNA Preparation

**Status:** Planned

- [ ] Record the current official curriculum and domain weights
- [ ] Map every curriculum objective to repository material
- [ ] Complete Kubernetes and container foundation notes
- [ ] Complete cloud-native architecture and CNCF landscape notes
- [ ] Complete networking, storage, observability, and delivery notes
- [ ] Add scenario-based review questions
- [ ] Add two timed mock exams and explained solutions

## Phase 3: CKAD Preparation

**Status:** Planned

- [ ] Application Design and Build exercises (multi-container, init containers, volumes, Jobs, CronJobs)
- [ ] Application Deployment exercises (rolling updates, blue/green, Helm)
- [ ] Application Observability and Maintenance (probes, debugging, logging)
- [ ] Application Environment, Configuration and Security (ConfigMaps, Secrets, SecurityContexts, ServiceAccounts)
- [ ] Services and Networking (Services, Ingress, NetworkPolicy)
- [ ] Timed exercises (imperative command practice)
- [ ] Mock exam scenarios
- [ ] Exam strategy and cheatsheet

## Phase 4: CKA Preparation

**Status:** Planned

- [ ] Cluster architecture overview
- [ ] Cluster installation and configuration (kubeadm)
- [ ] Cluster maintenance (upgrades, backups)
- [ ] Networking (CNI, CoreDNS, kube-proxy)
- [ ] Storage (PV, PVC, storage classes, dynamic provisioning)
- [ ] Troubleshooting (node, workload, network debugging)
- [ ] Security basics (RBAC, certificates, kubeconfig)

## Phase 5: KCSA Preparation

**Status:** Planned

- [ ] Record the current official curriculum and domain weights
- [ ] Map every curriculum objective to repository material
- [ ] Complete cloud-native and Kubernetes security notes
- [ ] Complete identity, workload, network, and data security notes
- [ ] Complete supply-chain, monitoring, and compliance notes
- [ ] Add scenario-based review questions
- [ ] Add two timed mock exams and explained solutions

## Phase 6: CKS Preparation

**Status:** Planned

- [ ] Cluster hardening
- [ ] System hardening
- [ ] Minimise microservice vulnerabilities
- [ ] Supply chain security
- [ ] Monitoring, logging and runtime security
- [ ] Fault-injection security scenarios
- [ ] Two timed mock exams and readiness checklist

## Phase 7: Go and Kubernetes APIs

**Status:** Planned

- [ ] client-go basics (list, watch, informers)
- [ ] Work queues
- [ ] Controller pattern
- [ ] Admission webhooks (validating and mutating)
- [ ] Metrics exporters (Prometheus client)
- [ ] CLI utilities using cobra/urfave

## Phase 8: Operators and Custom Resources

**Status:** Planned

- [ ] Custom Resource Definitions (CRDs)
- [ ] Reconciliation loop pattern
- [ ] Status subresources
- [ ] Finalisers
- [ ] Leader election
- [ ] Controller testing (envtest)
- [ ] Packaging and release process
- [ ] Operator lifecycle (OLM basics)

## Phase 9: GitOps, Observability and Security

**Status:** Planned

- [ ] Argo CD installation and application management
- [ ] Flux CD installation and kustomization
- [ ] GitOps repository patterns
- [ ] Prometheus and Grafana stack
- [ ] OpenTelemetry collector and SDK
- [ ] Policy as code (OPA/Gatekeeper, Kyverno)
- [ ] Supply-chain security (Cosign, SBOM, Syft)
- [ ] Runtime security (Falco)

## Phase 10: Kubestronaut Readiness and Maintenance

**Status:** Planned

- [ ] Verify all five tracks against the current official curricula
- [ ] Complete full-track readiness review
- [ ] Record certification dates privately
- [ ] Confirm all five certifications are active simultaneously
- [ ] Review CARE renewal relationships
- [ ] Follow CNCF onboarding and Standards of Excellence

---

> Items marked `[x]` are complete. Items marked `[ ]` are planned or in progress.
> This roadmap evolves with the repository. Check individual directory READMEs for current status.
