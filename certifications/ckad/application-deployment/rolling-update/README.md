# Lab: Rolling Update

## Objective

Deploy an application using a Kubernetes Deployment and perform a rolling update
to a new image version.

## Scenario

You have a Deployment running version 1 of an application. You need to update
it to version 2 with zero downtime using a rolling update strategy.

## Learning Outcomes

- Understand the Deployment rolling update strategy
- Use `kubectl set image` to trigger a rolling update
- Monitor rollout status
- Understand rollback with `kubectl rollout undo`
- Know how to configure `maxSurge` and `maxUnavailable`

## Prerequisites

- A running Kubernetes cluster
- `kubectl` configured and working

## Files

| File             | Description                     |
|------------------|---------------------------------|
| namespace.yaml   | Creates the lab namespace        |
| resources.yaml   | Deployment manifest              |
| validate.sh      | Validates the lab                |
| cleanup.sh       | Removes all lab resources        |

## Instructions

```bash
kubectl apply -f namespace.yaml
kubectl apply -f resources.yaml

# Watch the rollout
kubectl rollout status deployment/web-app -n ckad-deployment

# Trigger a rolling update
kubectl set image deployment/web-app web=nginx:1.27-alpine -n ckad-deployment

# Watch the update
kubectl rollout status deployment/web-app -n ckad-deployment

# Run validation
bash validate.sh
```

## Validation

```bash
kubectl get deployment web-app -n ckad-deployment
kubectl get pods -n ckad-deployment
kubectl rollout history deployment/web-app -n ckad-deployment
```

## Expected Result

All 3 replicas are running and the Deployment shows the new image.

## Troubleshooting

- Check events: `kubectl describe deployment web-app -n ckad-deployment`
- Check Pod logs: `kubectl logs -l app=web-app -n ckad-deployment`

## Cleanup

```bash
bash cleanup.sh
```

## Additional Challenges

1. Roll back to the previous revision
2. Pause the rollout mid-way and then resume it
3. Set a custom `progressDeadlineSeconds`

## Key Commands

```bash
kubectl set image deployment/<name> <container>=<image> -n <namespace>
kubectl rollout status deployment/<name> -n <namespace>
kubectl rollout history deployment/<name> -n <namespace>
kubectl rollout undo deployment/<name> -n <namespace>
kubectl rollout pause deployment/<name> -n <namespace>
kubectl rollout resume deployment/<name> -n <namespace>
```

## Lessons Learned

- Rolling updates replace Pods gradually, maintaining availability
- `maxSurge` controls how many extra Pods can be created during the update
- `maxUnavailable` controls how many Pods can be unavailable during the update
- Always check `rollout history` before undoing to understand available revisions
