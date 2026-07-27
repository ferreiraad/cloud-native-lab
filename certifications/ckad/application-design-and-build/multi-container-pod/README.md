# Lab: Multi-Container Pod

## Objective

Create a Kubernetes Pod with multiple containers sharing the same network namespace
and an emptyDir volume.

## Scenario

You need to deploy an application Pod with two containers: a main web server
and a log sidecar that reads from a shared volume.

## Learning Outcomes

- Understand the multi-container Pod pattern
- Use emptyDir volumes to share data between containers
- Understand that containers in a Pod share the same network namespace
- Know how to target a specific container with `kubectl logs` and `kubectl exec`

## Prerequisites

- A running Kubernetes cluster (Kind or Minikube)
- `kubectl` configured and working

## Files

| File            | Description                    |
|-----------------|-------------------------------|
| namespace.yaml  | Creates the lab namespace      |
| resources.yaml  | Multi-container Pod manifest   |
| validate.sh     | Validates the lab               |
| cleanup.sh      | Removes all lab resources       |

## Instructions

```bash
kubectl apply -f namespace.yaml
kubectl apply -f resources.yaml
bash validate.sh
```

## Validation

```bash
# Check the Pod is running
kubectl get pod multi-container-pod -n ckad-design

# Check both containers are running
kubectl get pod multi-container-pod -n ckad-design -o jsonpath='{.status.containerStatuses[*].name}'

# Tail logs from the sidecar container
kubectl logs multi-container-pod -n ckad-design -c log-sidecar

# Execute into the main container
kubectl exec -it multi-container-pod -n ckad-design -c web-server -- /bin/sh
```

## Expected Result

The Pod should be in `Running` state with both containers ready (2/2).

## Troubleshooting

- If the Pod is in `Pending`, check node resources: `kubectl describe node`
- If a container is in `CrashLoopBackOff`, check logs: `kubectl logs <pod> -c <container>`
- If the volume is not shared, confirm both containers reference the same `volumeMount` name

## Cleanup

```bash
bash cleanup.sh
```

## Additional Challenges

1. Add an init container that writes an initial message to the shared volume
2. Modify the sidecar to use a different image
3. Add resource requests and limits to each container

## Key Commands

```bash
kubectl get pods -n ckad-design
kubectl describe pod multi-container-pod -n ckad-design
kubectl logs multi-container-pod -n ckad-design -c web-server
kubectl exec -it multi-container-pod -n ckad-design -c web-server -- /bin/sh
```

## Lessons Learned

- Containers in a Pod share network (localhost) and can use volumes to share files
- Each container has its own filesystem apart from mounted volumes
- Use `-c <container>` to target a specific container in multi-container Pods
