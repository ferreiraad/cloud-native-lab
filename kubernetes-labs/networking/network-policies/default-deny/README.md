# Lab: Default Deny NetworkPolicy

## Objective

Create a default-deny NetworkPolicy and then selectively allow traffic
between specific Pods.

## Scenario

You need to implement network segmentation in a namespace. First apply a
default-deny policy to block all ingress traffic, then add an allow policy
to permit only traffic from a specific client Pod to the backend.

## Learning Outcomes

- Understand how NetworkPolicy controls Pod-to-Pod communication
- Apply a default-deny ingress policy to a namespace
- Create an allow policy using label selectors
- Test allowed and denied traffic using ephemeral Pods
- Understand CNI enforcement requirements

## Prerequisites

- A running Kubernetes cluster with a CNI that supports NetworkPolicy
  (e.g., Calico, Cilium, Weave Net)
- `kubectl` configured and working

> **Warning:** NetworkPolicy enforcement depends entirely on the CNI plugin.
> Kind uses kindnet by default, which **does not** enforce NetworkPolicy.
> To test NetworkPolicy enforcement, use Kind with Calico or Cilium,
> or use a cloud-managed cluster.

## Files

| File                 | Description                              |
|----------------------|------------------------------------------|
| namespace.yaml       | Creates the lab namespace                |
| pods.yaml            | Backend Pod, client Pod, and Service     |
| default-deny.yaml    | Default-deny ingress NetworkPolicy       |
| allow-client.yaml    | Allow policy for the client Pod          |
| validate.sh          | Validation instructions                  |
| cleanup.sh           | Removes all lab resources                |

## Instructions

```bash
kubectl apply -f namespace.yaml
kubectl apply -f pods.yaml

# Test connectivity (should succeed before policies are applied)
kubectl exec client-pod -n k8s-netpol -- wget -qO- http://backend-svc --timeout=3

# Apply default-deny policy
kubectl apply -f default-deny.yaml

# Test again (should fail if CNI enforces NetworkPolicy)
kubectl exec client-pod -n k8s-netpol -- wget -qO- http://backend-svc --timeout=3 || echo "Blocked (expected)"

# Apply allow policy
kubectl apply -f allow-client.yaml

# Test again (should succeed)
kubectl exec client-pod -n k8s-netpol -- wget -qO- http://backend-svc --timeout=3
```

## Validation

```bash
kubectl get networkpolicy -n k8s-netpol
kubectl describe networkpolicy default-deny -n k8s-netpol
kubectl describe networkpolicy allow-client -n k8s-netpol
```

## Expected Result

- Traffic is blocked after default-deny policy is applied
- Traffic is allowed after allow-client policy is applied
- Policies are visible with `kubectl get networkpolicy`

## Troubleshooting

- If traffic is not blocked: verify that the CNI enforces NetworkPolicy
- If the client cannot reach the backend with the allow policy: check Pod labels match the selector

## Cleanup

```bash
bash cleanup.sh
```

## Additional Challenges

1. Add an egress default-deny policy
2. Allow only traffic on port 80
3. Use a `namespaceSelector` to allow traffic from a different namespace

## Key Commands

```bash
kubectl get networkpolicy -n <namespace>
kubectl describe networkpolicy <name> -n <namespace>
```

## Lessons Learned

- A default-deny policy must be explicitly created; the default is to allow all traffic
- NetworkPolicy enforcement requires a compatible CNI
- Policies are additive: if any policy allows traffic, it is permitted
- Empty `podSelector` applies the policy to all Pods in the namespace
