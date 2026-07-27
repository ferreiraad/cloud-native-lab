# Cloud Native Glossary

Key terms used in cloud-native engineering and this repository.

## C

**CKA (Certified Kubernetes Administrator)**
A professional certification from the Linux Foundation that validates the ability
to install, configure, and manage Kubernetes clusters.

**CKAD (Certified Kubernetes Application Developer)**
A professional certification from the Linux Foundation that validates the ability
to design, deploy, and configure cloud-native applications on Kubernetes.

**CKS (Certified Kubernetes Security Specialist)**
A professional certification from the Linux Foundation focused on Kubernetes security.

**CNCF (Cloud Native Computing Foundation)**
An open-source software foundation that hosts and promotes cloud-native projects
including Kubernetes, Prometheus, Envoy, and many others.

**ConfigMap**
A Kubernetes object for storing non-sensitive configuration data as key-value pairs.

**Container**
A lightweight, portable unit of software that packages application code and dependencies.

**CRD (Custom Resource Definition)**
A Kubernetes API extension that allows users to define custom resource types.

**CNI (Container Network Interface)**
A specification for network plugins that provide networking for container runtimes.

## D

**DaemonSet**
A Kubernetes workload that ensures a Pod runs on every (or selected) node in the cluster.

**Deployment**
A Kubernetes object that manages a set of identical Pods and supports rolling updates and rollbacks.

## E

**etcd**
A distributed key-value store used by Kubernetes to store all cluster state.

## G

**GitOps**
An operational framework that applies DevOps practices to infrastructure automation,
using Git as the source of truth for declarative infrastructure and application definitions.

## H

**Helm**
The package manager for Kubernetes. Helm uses charts to define, install and upgrade Kubernetes applications.

## I

**Ingress**
A Kubernetes API object that provides HTTP and HTTPS routing from outside the cluster to Services.

## J

**Job**
A Kubernetes workload that creates one or more Pods to run a task to completion.

## K

**kubectl**
The command-line interface for communicating with a Kubernetes API server.

**Kubernetes**
An open-source container orchestration platform for automating deployment, scaling,
and management of containerised applications.

**Kustomize**
A Kubernetes-native configuration management tool that uses overlays to customise
YAML manifests without templating.

## N

**Namespace**
A virtual cluster within a Kubernetes cluster, used for resource isolation and access control.

**NetworkPolicy**
A Kubernetes object that controls network traffic between Pods and external endpoints.

## O

**OCI (Open Container Initiative)**
A set of open standards for container image formats and container runtime specifications.

**Operator**
A software extension to Kubernetes that uses custom resources to manage applications.
Operators encode operational knowledge as code.

**OpenTelemetry**
A CNCF project providing a vendor-agnostic API, SDK, and tools for distributed tracing,
metrics, and logs.

## P

**PersistentVolume (PV)**
A piece of storage provisioned in the cluster.

**PersistentVolumeClaim (PVC)**
A request for storage by a user.

**Pod**
The smallest deployable unit in Kubernetes. A Pod contains one or more containers.

**Prometheus**
A CNCF graduated monitoring and alerting toolkit.

## R

**RBAC (Role-Based Access Control)**
A Kubernetes mechanism for controlling access to the API based on roles and bindings.

**ReplicaSet**
A Kubernetes object that maintains a stable set of replica Pods.

## S

**Secret**
A Kubernetes object for storing sensitive data such as passwords and tokens.
Note: Secrets are base64-encoded, not encrypted at rest by default.

**Service**
A Kubernetes object that provides a stable network endpoint for accessing a set of Pods.

**ServiceAccount**
A Kubernetes object that provides an identity for Pods to interact with the API server.

**StatefulSet**
A Kubernetes workload for managing stateful applications with stable network identities
and persistent storage.

## T

**Taint**
A property on a node that repels Pods unless the Pod has a matching Toleration.

**Toleration**
A Pod property that allows scheduling onto nodes with matching Taints.

## V

**Volume**
A directory in a Pod that containers can access. Volumes may be backed by various
storage types (emptyDir, hostPath, PVC, ConfigMap, Secret, etc.).

---

> This glossary covers key terms relevant to this repository.
> For the comprehensive CNCF glossary, see [glossary.cncf.io](https://glossary.cncf.io/).
