# Troubleshooting

Labs and runbooks for debugging common Kubernetes issues.

## Common Debugging Steps

```bash
# Pod not starting
kubectl describe pod <name> -n <namespace>
kubectl logs <name> -n <namespace>
kubectl get events -n <namespace> --sort-by='.lastTimestamp'

# Service not reachable
kubectl get endpoints <service> -n <namespace>
kubectl get pods -l <selector> -n <namespace>

# Node issues
kubectl describe node <node-name>
kubectl get node <node-name> -o yaml
```

## Planned Labs

- CrashLoopBackOff debugging
- Pending Pod debugging
- Service connectivity issues
- Node not ready scenarios
- Resource pressure (CPU/memory)
