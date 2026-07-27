# Lab: Configure Probes

## Objective

Configure liveness, readiness, and startup probes on a Kubernetes Pod.

## Scenario

You are deploying a web application that needs health checks to ensure:
- The container restarts if it becomes unhealthy (liveness)
- Traffic is only sent when the application is ready (readiness)
- The container is given enough time to start up (startup probe)

## Learning Outcomes

- Understand the difference between liveness, readiness and startup probes
- Configure HTTP, TCP, and exec probes
- Understand `initialDelaySeconds`, `periodSeconds`, `failureThreshold`, and `successThreshold`
- Observe probe failures and understand how Kubernetes responds

## Prerequisites

- A running Kubernetes cluster
- `kubectl` configured and working

## Files

| File            | Description                    |
|-----------------|-------------------------------|
| namespace.yaml  | Creates the lab namespace      |
| resources.yaml  | Pod with probes configured     |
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
kubectl get pod probe-demo -n ckad-observability
kubectl describe pod probe-demo -n ckad-observability
```

## Expected Result

Pod is in `Running` state with all probes passing.

## Troubleshooting

- If the Pod keeps restarting, the liveness probe is failing
- Check events: `kubectl describe pod probe-demo -n ckad-observability`
- Verify the probe path and port match the application

## Cleanup

```bash
bash cleanup.sh
```

## Additional Challenges

1. Introduce a deliberate liveness probe failure and observe the restart
2. Configure a TCP probe instead of HTTP
3. Add a startup probe with a long `failureThreshold` for slow-starting apps

## Key Commands

```bash
kubectl describe pod <name> -n <namespace>
kubectl get events -n <namespace> --sort-by='.lastTimestamp'
```

## Lessons Learned

- Liveness probes restart failing containers; readiness probes remove them from Service endpoints
- Startup probes protect slow-starting containers from premature liveness probe failures
- Set `initialDelaySeconds` to give the application time to start
