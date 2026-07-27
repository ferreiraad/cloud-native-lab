# Lab: Pod with ConfigMap

## Objective

Create a ConfigMap and expose its values as environment variables in a Pod.

## Scenario

You need to configure an application with non-sensitive settings such as
the application environment, log level, and connection limits.

## Learning Outcomes

- Create a ConfigMap from literal values
- Expose ConfigMap values as environment variables using `envFrom` and `env`
- Verify that environment variables are available inside the container
- Clean up ConfigMap and Pod resources

## Prerequisites

- A running Kubernetes cluster (Kind or Minikube)
- `kubectl` configured and working

## Files

| File             | Description                          |
|------------------|--------------------------------------|
| namespace.yaml   | Creates the lab namespace            |
| config-map.yaml  | ConfigMap with application settings  |
| pod.yaml         | Pod that consumes the ConfigMap      |
| validate.sh      | Validates the lab                    |
| cleanup.sh       | Removes all lab resources            |

## Instructions

```bash
kubectl apply -f namespace.yaml
kubectl apply -f config-map.yaml
kubectl apply -f pod.yaml
bash validate.sh
```

## Validation

```bash
kubectl get configmap app-settings -n k8s-config-lab
kubectl get pod config-reader -n k8s-config-lab
kubectl logs config-reader -n k8s-config-lab
```

## Expected Result

The Pod logs show the ConfigMap values printed as environment variables.

## Troubleshooting

- If the Pod fails: `kubectl describe pod config-reader -n k8s-config-lab`
- Verify the ConfigMap exists: `kubectl get cm -n k8s-config-lab`
- Check that the ConfigMap name in the Pod spec matches exactly

## Cleanup

```bash
bash cleanup.sh
```

## Additional Challenges

1. Mount the ConfigMap as a file in a volume
2. Update a ConfigMap key and observe how the application picks it up
3. Add a second ConfigMap with different settings

## Key Commands

```bash
kubectl create configmap <name> --from-literal=key=value
kubectl get configmap <name> -o yaml
kubectl describe configmap <name>
```

## Lessons Learned

- `envFrom.configMapRef` injects all keys as environment variables
- `env.valueFrom.configMapKeyRef` selects individual keys
- ConfigMap updates do not automatically restart Pods using `env` injection
- Volume-mounted ConfigMaps refresh periodically without Pod restart
