# Kubernetes Troubleshooting

Common Kubernetes issues and debugging steps.

## Pod Not Starting

### CrashLoopBackOff

The container starts and immediately exits.

```bash
# Check logs (current and previous)
kubectl logs <pod> -n <namespace>
kubectl logs <pod> --previous -n <namespace>

# Check events
kubectl describe pod <pod> -n <namespace>
```

Common causes:
- Application crash on startup (check application logs)
- Missing environment variables or ConfigMaps
- Missing Secrets
- Volume mount errors
- Wrong command or entry point

### Pending Pod

The Pod is not scheduled.

```bash
kubectl describe pod <pod> -n <namespace>
kubectl get events -n <namespace> --sort-by='.lastTimestamp'
kubectl describe node
```

Common causes:
- Insufficient resources (CPU/memory): check node resource usage
- Taints and tolerations mismatch
- NodeSelector or affinity not satisfied
- PVC not bound

### ImagePullBackOff

Kubernetes cannot pull the container image.

```bash
kubectl describe pod <pod> -n <namespace>
```

Common causes:
- Wrong image name or tag
- Image registry authentication required
- Registry unreachable from cluster

## Service Not Reachable

```bash
# Check Service and endpoints
kubectl get service <name> -n <namespace>
kubectl get endpoints <name> -n <namespace>

# Verify selector labels match Pod labels
kubectl get pods -l <selector> -n <namespace>

# Test connectivity from inside the cluster
kubectl run debug --image=busybox --rm -it --restart=Never -- wget -qO- http://<service>.<namespace>
```

Common causes:
- Service selector does not match Pod labels
- Wrong targetPort (check containerPort in Pod spec)
- NetworkPolicy blocking traffic

## Node Not Ready

```bash
kubectl describe node <node-name>
kubectl get node <node-name> -o yaml
journalctl -u kubelet -n 100   # On the node
```

Common causes:
- kubelet not running
- Disk pressure
- Memory pressure
- Network unreachable

## General Debugging

```bash
# Get all resources in a namespace
kubectl get all -n <namespace>

# Watch for changes
kubectl get pods -n <namespace> -w

# Check resource usage
kubectl top pods -n <namespace>
kubectl top nodes

# Port forward for local testing
kubectl port-forward pod/<name> 8080:80 -n <namespace>
kubectl port-forward service/<name> 8080:80 -n <namespace>
```
