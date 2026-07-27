# Tests

Automated validation tests for repository content.

## Directories

| Directory                                  | Description                               |
|--------------------------------------------|-------------------------------------------|
| [manifest-validation/](manifest-validation/) | Kubernetes manifest validation tests    |
| [integration/](integration/)               | Integration tests for lab exercises       |
| [smoke/](smoke/)                           | Smoke tests for basic cluster health      |

## Running Tests

```bash
# Validate all manifests
make validate

# Run all available tests
make test
```

## Manifest Validation

The `validate-manifests.sh` script in `scripts/` validates Kubernetes YAML files
using kubeconform (if installed) or kubectl dry-run.

See [../scripts/validate-manifests.sh](../scripts/validate-manifests.sh) for details.
