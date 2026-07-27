# CKAD — Certified Kubernetes Application Developer

> **Note:** Always confirm the current official CKAD curriculum at
> [training.linuxfoundation.org](https://training.linuxfoundation.org/)
> before your exam. Exam weightings and topics are subject to change.

## Purpose

This track provides hands-on exercises for the CKAD examination.
The focus is on deploying, configuring and managing application workloads
on Kubernetes using the tools and techniques expected in the exam.

## How Exercises Are Organised

Each domain directory contains one or more labs. Every lab follows this structure:

```text
lab-name/
├── README.md         # Objective, instructions, learning outcomes, validation
├── namespace.yaml    # Dedicated namespace for the lab
├── resources.yaml    # Kubernetes manifests (may be split into multiple files)
├── validate.sh       # Validation commands to confirm correct results
└── cleanup.sh        # Cleanup commands to remove all created resources
```

## Timed Exercises

CKAD is a performance-based exam. Speed and accuracy are essential.

Principles for timed practice:

1. Use `kubectl` imperative commands to generate YAML scaffolding quickly
2. Set up shell aliases before starting: `alias k=kubectl`
3. Enable kubectl autocompletion: `source <(kubectl completion bash)`
4. Use `--dry-run=client -o yaml` to preview resources before applying
5. Work through exercises under a strict time limit
6. Focus on the most common resource types first

## Command-Line Speed and Accuracy

Practice these imperative patterns:

```bash
# Create a pod quickly
kubectl run mypod --image=nginx --restart=Never --dry-run=client -o yaml > pod.yaml

# Create a deployment
kubectl create deployment myapp --image=nginx --replicas=3 --dry-run=client -o yaml

# Expose a deployment
kubectl expose deployment myapp --port=80 --type=ClusterIP

# Create a configmap
kubectl create configmap myconfig --from-literal=key=value

# Create a secret
kubectl create secret generic mysecret --from-literal=******
```

## Validation Requirements

Every lab must be validated before moving on:

- All resources are in the correct namespace
- All Pods are in `Running` or `Completed` state
- Services reach the correct endpoints
- ConfigMaps and Secrets are mounted correctly
- Output of `validate.sh` shows no errors

## Cleanup Requirements

Every lab must be cleaned up after completion:

- Run `bash cleanup.sh` from within the lab directory
- Confirm the namespace is removed: `kubectl get namespace <name>`
- Do not leave resources running between unrelated labs

## Progress Checklist

- [ ] Application Design and Build
  - [ ] Multi-container Pod
- [ ] Application Deployment
  - [ ] Rolling Update
- [ ] Application Observability and Maintenance
  - [ ] Configure Probes
- [ ] Application Environment, Configuration and Security
  - [ ] ConfigMap and Secret
- [ ] Services and Networking
  - [ ] ClusterIP Service
- [ ] Timed Exercises
- [ ] Mock Exams
- [ ] Exam Strategy

## Domain Directories

- [Application Design and Build](application-design-and-build/)
- [Application Deployment](application-deployment/)
- [Application Observability and Maintenance](application-observability-and-maintenance/)
- [Application Environment, Configuration and Security](application-environment-configuration-and-security/)
- [Services and Networking](services-and-networking/)
- [Mock Exams](mock-exams/)
- [Timed Exercises](timed-exercises/)
- [Exam Strategy](exam-strategy/)
