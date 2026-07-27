# Lab: ClusterIP Service

## Objective

Expose a Deployment internally within the cluster using a ClusterIP Service.

## Scenario

You have a web backend Deployment that needs to be accessible to other Pods
inside the cluster. Create a ClusterIP Service to expose it on port 80.

## Learning Outcomes

- Understand ClusterIP Service type
- Understand how selector labels connect a Service to Pods
- Verify Service endpoints
- Test connectivity from within the cluster
- Understand DNS-based service discovery

## Prerequisites

- A running Kubernetes cluster
- `kubectl` configured and working

## Files

| File            | Description                          |
|-----------------|--------------------------------------|
| namespace.yaml  | Creates the lab namespace            |
| resources.yaml  | Deployment and ClusterIP Service     |
| validate.sh     | Validates the lab                    |
| cleanup.sh      | Removes all lab resources            |

## Instructions

```bash
kubectl apply -f namespace.yaml
kubectl apply -f resources.yaml
bash validate.sh
```

## Validation

```bash
kubectl get service web-backend-svc -n ckad-networking
kubectl get endpoints web-backend-svc -n ckad-networking
kubectl describe service web-backend-svc -n ckad-networking
```

Test connectivity from within the cluster:

```bash
kubectl run test-client --image=busybox:1.36 --rm -it --restart=Never \
  -n ckad-networking \
  -- wget -qO- http://web-backend-svc
```

## Expected Result

The Service has two endpoints matching the two Deployment Pods.
The test client successfully reaches the Service.

## Troubleshooting

- If endpoints are empty: verify the Service selector matches the Pod labels
- Check: `kubectl get pods -l app=web-backend -n ckad-networking`

## Cleanup

```bash
bash cleanup.sh
```

## Additional Challenges

1. Create a NodePort Service to expose the application externally
2. Test DNS resolution: `nslookup web-backend-svc.ckad-networking.svc.cluster.local`
3. Scale the Deployment and confirm the endpoint list updates

## Key Commands

```bash
kubectl get service -n <namespace>
kubectl get endpoints -n <namespace>
kubectl describe service <name> -n <namespace>
kubectl run test --image=busybox --rm -it --restart=Never -- wget -qO- http://<service>
```

## Lessons Learned

- ClusterIP is the default Service type and is only reachable from within the cluster
- The Service selector must exactly match the Pod labels
- Kubernetes DNS resolves `<service>.<namespace>.svc.cluster.local`
- Check `endpoints` to debug connectivity issues — empty endpoints mean the selector does not match
