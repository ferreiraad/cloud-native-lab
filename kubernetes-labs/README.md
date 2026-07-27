# Kubernetes Labs

General-purpose Kubernetes exercises covering core concepts, workloads, configuration,
networking, storage, security, observability, and scheduling.

## Structure

| Directory                | Topics                                                    |
|--------------------------|-----------------------------------------------------------|
| [core-concepts/](core-concepts/)         | Pods, namespaces, labels, annotations          |
| [workloads/](workloads/)                 | Deployments, DaemonSets, StatefulSets, Jobs    |
| [configuration/](configuration/)         | ConfigMaps, Secrets, environment variables     |
| [networking/](networking/)               | Services, Ingress, NetworkPolicy, Gateway API  |
| [storage/](storage/)                     | PVs, PVCs, StorageClasses, volumes             |
| [security/](security/)                   | RBAC, security contexts, pod security          |
| [observability/](observability/)         | Probes, logging, metrics, debugging            |
| [scheduling/](scheduling/)               | Affinity, taints, topology spread              |
| [troubleshooting/](troubleshooting/)     | Debugging patterns                             |
| [custom-resources/](custom-resources/)   | CRDs and custom resources                      |
| [controllers/](controllers/)             | Controller pattern                             |
| [operators/](operators/)                 | Operator development                           |
| [helm/](helm/)                           | Helm charts and exercises                      |
| [kustomize/](kustomize/)                 | Kustomize bases and overlays                   |
| [clusters/](clusters/)                   | Local cluster setup (Kind, Minikube, k3d)      |

## Getting Started

```bash
# Create a local Kind cluster
make cluster-create

# Run a starter lab
cd configuration/config-maps/pod-with-config-map
kubectl apply -f namespace.yaml
kubectl apply -f config-map.yaml
kubectl apply -f pod.yaml
bash validate.sh
```
