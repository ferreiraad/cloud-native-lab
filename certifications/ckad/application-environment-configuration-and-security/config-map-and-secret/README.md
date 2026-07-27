# Lab: ConfigMap and Secret

## Objective

Create a ConfigMap and a Secret, then consume them as environment variables in a Pod.

## Scenario

Your application requires configuration values and credentials injected as
environment variables. Use a ConfigMap for non-sensitive configuration and
a Secret for sensitive values.

## Learning Outcomes

- Create ConfigMaps and Secrets declaratively
- Consume ConfigMap values with `envFrom`
- Consume Secret values with `env.valueFrom.secretKeyRef`
- Understand the difference between ConfigMaps and Secrets
- Understand that Secrets are base64-encoded, not encrypted by default

## Prerequisites

- A running Kubernetes cluster
- `kubectl` configured and working

## Files

| File            | Description                          |
|-----------------|--------------------------------------|
| namespace.yaml  | Creates the lab namespace            |
| resources.yaml  | ConfigMap, Secret, and Pod manifests |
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
kubectl get pod config-demo -n ckad-config
kubectl logs config-demo -n ckad-config
kubectl get configmap app-config -n ckad-config -o yaml
```

## Expected Result

The Pod logs show the ConfigMap values printed and confirms the Secret key is set.

## Troubleshooting

- If the Pod fails, check: `kubectl describe pod config-demo -n ckad-config`
- Verify the ConfigMap and Secret exist: `kubectl get cm,secrets -n ckad-config`

## Cleanup

```bash
bash cleanup.sh
```

## Additional Challenges

1. Mount the ConfigMap as a volume file instead of environment variables
2. Create the Secret imperatively using `kubectl create secret`
3. Add a second container that reads from the same ConfigMap

## Key Commands

```bash
kubectl create configmap myconfig --from-literal=key=value
kubectl create secret generic mysecret --from-literal=******
kubectl get configmap <name> -o yaml
kubectl get secret <name> -o jsonpath='{.data}'
```

## Lessons Learned

- Secrets are base64-encoded, not encrypted; use external secret managers in production
- `envFrom` injects all keys from a ConfigMap or Secret as environment variables
- Individual keys can be selected using `env.valueFrom.configMapKeyRef` or `secretKeyRef`
