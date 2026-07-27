# Lab: Web Deployment

## Objective

Create a Deployment with three replicas of a web server, expose it with a ClusterIP Service,
and practise rolling updates and rollbacks.

## Scenario

Deploy a lightweight nginx web server with health checks, expose it via a Service,
and practice scaling, updating, and rolling back the Deployment.

## Learning Outcomes

- Create a Deployment with multiple replicas
- Configure liveness and readiness probes
- Expose a Deployment using a ClusterIP Service
- Validate rollout status and endpoints
- Scale a Deployment
- Update the image and trigger a rolling update
- Roll back to a previous revision

## Prerequisites

- A running Kubernetes cluster
- `kubectl` configured and working

## Files

| File             | Description                    |
|------------------|-------------------------------|
| namespace.yaml   | Creates the lab namespace      |
| deployment.yaml  | nginx Deployment               |
| service.yaml     | ClusterIP Service              |
| validate.sh      | Validates the lab              |
| cleanup.sh       | Removes all lab resources      |

## Instructions

```bash
kubectl apply -f namespace.yaml
kubectl apply -f deployment.yaml
kubectl apply -f service.yaml
bash validate.sh
```

## Validation

```bash
kubectl rollout status deployment/web-server -n k8s-workloads
kubectl get pods -l app=web-server -n k8s-workloads
kubectl get service web-server-svc -n k8s-workloads
kubectl get endpoints web-server-svc -n k8s-workloads
```

## Scaling

```bash
kubectl scale deployment web-server --replicas=5 -n k8s-workloads
kubectl get pods -n k8s-workloads -w
```

## Updating the Image

```bash
kubectl set image deployment/web-server web=nginx:1.27-alpine -n k8s-workloads
kubectl rollout status deployment/web-server -n k8s-workloads
```

## Rolling Back

```bash
kubectl rollout history deployment/web-server -n k8s-workloads
kubectl rollout undo deployment/web-server -n k8s-workloads
kubectl rollout status deployment/web-server -n k8s-workloads
```

## Expected Result

- 3 replicas running and ready
- Service has 3 endpoints
- Rolling update completes successfully
- Rollback restores the previous revision

## Troubleshooting

- If Pods are `Pending`: check node resources or `kubectl describe pod`
- If probes fail: verify the path and port in the probe spec
- If endpoints are empty: verify the Service selector matches Pod labels

## Cleanup

```bash
bash cleanup.sh
```

## Key Commands

```bash
kubectl rollout status deployment/<name> -n <namespace>
kubectl rollout history deployment/<name> -n <namespace>
kubectl rollout undo deployment/<name> -n <namespace>
kubectl scale deployment/<name> --replicas=<n> -n <namespace>
kubectl set image deployment/<name> <container>=<image> -n <namespace>
```

## Lessons Learned

- Deployments manage ReplicaSets and enable rolling updates
- Probes ensure traffic is only sent to healthy, ready Pods
- `rollout history` shows available revisions for rollback
- Scaling is immediate; rolling updates are controlled by strategy settings
