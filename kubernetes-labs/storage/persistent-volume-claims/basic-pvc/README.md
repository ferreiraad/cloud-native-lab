# Lab: Basic PVC

## Objective

Create a PersistentVolumeClaim and mount it in a Pod.

## Scenario

You need to provide persistent storage to an application Pod so that
data survives container restarts.

## Learning Outcomes

- Create a PersistentVolumeClaim
- Mount a PVC as a volume in a Pod
- Verify data persists across Pod restarts
- Understand the difference between static and dynamic provisioning

## Prerequisites

- A running Kubernetes cluster with a default StorageClass
- `kubectl` configured and working

> **Note:** Dynamic provisioning requires a default StorageClass.
> Kind provides a `standard` StorageClass by default.
> If you are using a different cluster, check: `kubectl get storageclass`

## Files

| File          | Description                        |
|---------------|------------------------------------|
| namespace.yaml | Creates the lab namespace          |
| pvc.yaml       | PersistentVolumeClaim manifest     |
| pod.yaml       | Pod that mounts the PVC            |
| validate.sh    | Validates the lab                  |
| cleanup.sh     | Removes all lab resources          |

## Instructions

```bash
kubectl apply -f namespace.yaml
kubectl apply -f pvc.yaml
kubectl apply -f pod.yaml
bash validate.sh
```

## Validation

```bash
kubectl get pvc -n k8s-storage
kubectl get pod storage-writer -n k8s-storage
kubectl exec storage-writer -n k8s-storage -- cat /data/hello.txt
```

## Expected Result

- PVC is bound
- Pod is running
- Data written to `/data/hello.txt` persists in the volume

## Troubleshooting

- If the PVC is `Pending`, there may be no available StorageClass or PV
  - Check: `kubectl get storageclass`
  - Check: `kubectl describe pvc data-claim -n k8s-storage`
- If the Pod is `Pending`, the PVC may not be bound yet

## Cleanup

```bash
bash cleanup.sh
```

> **Note:** Deleting the namespace will also delete the PVC and any associated PV
> that was dynamically provisioned. Data will be lost.

## Additional Challenges

1. Write data to the volume, delete the Pod, recreate it, and verify data persists
2. Create a PVC with `ReadWriteMany` access mode (requires a supported StorageClass)
3. Create a PV manually and bind a PVC to it statically

## Key Commands

```bash
kubectl get pvc -n <namespace>
kubectl get pv
kubectl describe pvc <name> -n <namespace>
kubectl get storageclass
```

## Lessons Learned

- Dynamic provisioning creates a PV automatically when a PVC is created
- The StorageClass determines the type and behaviour of the PV
- PVCs use AccessModes: `ReadWriteOnce`, `ReadWriteMany`, `ReadOnlyMany`
- Data survives Pod restarts but is lost if the PVC is deleted
