# kubectl Cheatsheet

A practical reference for common `kubectl` commands.

## Contexts and Namespaces

```bash
# List contexts
kubectl config get-contexts

# Switch context
kubectl config use-context <context-name>

# Set default namespace for current context
kubectl config set-context --current --namespace=<namespace>

# View current context
kubectl config current-context
```

## Pods

```bash
# List Pods
kubectl get pods -n <namespace>
kubectl get pods --all-namespaces

# Get Pod details
kubectl describe pod <name> -n <namespace>

# Get Pod logs
kubectl logs <pod> -n <namespace>
kubectl logs <pod> -c <container> -n <namespace>
kubectl logs -f <pod> -n <namespace>                    # follow
kubectl logs --previous <pod> -n <namespace>            # previous container

# Execute into a Pod
kubectl exec -it <pod> -n <namespace> -- /bin/sh
kubectl exec -it <pod> -c <container> -n <namespace> -- /bin/bash

# Create a temporary debug Pod
kubectl run debug --image=busybox --rm -it --restart=Never -- /bin/sh
```

## Deployments

```bash
# Create a Deployment
kubectl create deployment <name> --image=<image> --replicas=3

# Get Deployment status
kubectl get deployment <name> -n <namespace>
kubectl rollout status deployment/<name> -n <namespace>

# Scale
kubectl scale deployment <name> --replicas=5 -n <namespace>

# Update image
kubectl set image deployment/<name> <container>=<image> -n <namespace>

# Rollout history
kubectl rollout history deployment/<name> -n <namespace>

# Rollback
kubectl rollout undo deployment/<name> -n <namespace>
kubectl rollout undo deployment/<name> --to-revision=2 -n <namespace>

# Pause and resume rollout
kubectl rollout pause deployment/<name> -n <namespace>
kubectl rollout resume deployment/<name> -n <namespace>
```

## Services

```bash
# Expose a Deployment
kubectl expose deployment <name> --port=80 --type=ClusterIP -n <namespace>

# Get Services
kubectl get service -n <namespace>
kubectl get endpoints -n <namespace>

# Port forward
kubectl port-forward service/<name> 8080:80 -n <namespace>
kubectl port-forward pod/<name> 8080:80 -n <namespace>
```

## ConfigMaps

```bash
# Create ConfigMap
kubectl create configmap <name> --from-literal=key=value
kubectl create configmap <name> --from-file=<file>

# Get ConfigMap
kubectl get configmap <name> -o yaml -n <namespace>
kubectl describe configmap <name> -n <namespace>
```

## Secrets

```bash
# Create Secret
kubectl create secret generic <name> --from-literal=key=value
kubectl create secret generic <name> --from-file=<file>
kubectl create secret tls <name> --cert=<cert> --key=<key>

# Get Secret (decoded)
kubectl get secret <name> -o jsonpath='{.data.<key>}' -n <namespace> | base64 -d
```

## Jobs and CronJobs

```bash
# Create Job
kubectl create job <name> --image=<image>

# Run job from CronJob
kubectl create job --from=cronjob/<cronjob-name> <job-name> -n <namespace>

# List Jobs
kubectl get jobs -n <namespace>
kubectl get cronjobs -n <namespace>
```

## Labels and Annotations

```bash
# Add a label
kubectl label pod <name> key=value -n <namespace>

# Remove a label
kubectl label pod <name> key- -n <namespace>

# Select by label
kubectl get pods -l app=<name> -n <namespace>
kubectl get pods -l 'env in (staging,production)' -n <namespace>

# Add annotation
kubectl annotate pod <name> description="my pod" -n <namespace>
```

## Resource Usage

```bash
# Node resource usage
kubectl top nodes

# Pod resource usage
kubectl get pods -n <namespace>
kubectl top pods -n <namespace>
```

## Events

```bash
kubectl get events -n <namespace>
kubectl get events -n <namespace> --sort-by='.lastTimestamp'
kubectl get events -n <namespace> --field-selector reason=Failed
```

## JSONPath

```bash
# Get a specific field
kubectl get pod <name> -o jsonpath='{.status.podIP}'

# Get multiple fields
kubectl get pods -o jsonpath='{range .items[*]}{.metadata.name}{"\t"}{.status.phase}{"\n"}{end}'

# Custom columns
kubectl get pods -o custom-columns=NAME:.metadata.name,STATUS:.status.phase,NODE:.spec.nodeName
```

## Dry-run and Generate YAML

```bash
# Dry run a create command
kubectl create deployment myapp --image=nginx --dry-run=client -o yaml

# Generate Pod YAML
kubectl run mypod --image=nginx --restart=Never --dry-run=client -o yaml > pod.yaml

# Generate ConfigMap YAML
kubectl create configmap myconfig --from-literal=key=value --dry-run=client -o yaml

# Apply with dry-run
kubectl apply -f manifest.yaml --dry-run=client
kubectl apply -f manifest.yaml --dry-run=server
```

## Useful Aliases

```bash
alias k=kubectl
alias kns='kubectl config set-context --current --namespace'
alias kctx='kubectl config use-context'
```

## Autocompletion

```bash
# Bash
source <(kubectl completion bash)
echo "source <(kubectl completion bash)" >> ~/.bashrc

# Zsh
source <(kubectl completion zsh)
echo "source <(kubectl completion zsh)" >> ~/.zshrc
```
