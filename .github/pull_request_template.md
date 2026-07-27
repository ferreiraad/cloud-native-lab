## Description

Briefly describe the changes in this pull request.

## Type of Change

- [ ] New lab or exercise
- [ ] Bug fix or correction
- [ ] Documentation update
- [ ] Script or automation improvement
- [ ] Refactoring (no behaviour change)
- [ ] Other (describe below)

## Lab or Area Affected

Specify the directory or area affected by this change.

## Checklist

- [ ] Directory and file names use lowercase kebab-case
- [ ] README.md is complete and follows the lab template
- [ ] Kubernetes YAML passes manifest validation (`make validate`)
- [ ] Shell scripts pass ShellCheck (`make lint-shell`)
- [ ] Markdown passes markdownlint (`make lint-markdown`)
- [ ] YAML passes yamllint (`make lint-yaml`)
- [ ] No secrets, credentials or real values committed
- [ ] Cleanup script only removes resources created by this lab
- [ ] Validation script works correctly
- [ ] Links in README files are correct

## Testing

Describe how you tested this change. Include any commands run.

```bash
# Example
kubectl apply -f namespace.yaml
kubectl apply -f resources.yaml
bash validate.sh
bash cleanup.sh
```

## Related Issues

Closes #
