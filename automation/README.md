# Automation

Scripts, Makefiles, and GitHub Actions for automating lab tasks.

## Directories

| Directory                         | Description                                   |
|-----------------------------------|-----------------------------------------------|
| [scripts/setup/](scripts/setup/)         | Environment setup scripts              |
| [scripts/validation/](scripts/validation/) | Validation scripts                  |
| [scripts/cleanup/](scripts/cleanup/)     | Cleanup scripts                        |
| [scripts/troubleshooting/](scripts/troubleshooting/) | Diagnostic scripts        |
| [makefiles/](makefiles/)                 | Reusable Makefile snippets             |
| [github-actions/](github-actions/)       | Reusable GitHub Actions workflows      |

## Root Scripts

The main utility scripts are in [../scripts/](../scripts/):

| Script                    | Purpose                                  |
|---------------------------|------------------------------------------|
| check-prerequisites.sh    | Verify required tools are installed      |
| create-kind-cluster.sh    | Create a local Kind cluster              |
| delete-kind-cluster.sh    | Delete the local Kind cluster            |
| validate-manifests.sh     | Validate Kubernetes YAML manifests       |
| cleanup.sh                | Remove temporary local files             |

## Root Makefile

The [../Makefile](../Makefile) provides common targets:

```bash
make help           # Show available targets
make check          # Check prerequisites
make cluster-create # Create Kind cluster
make cluster-delete # Delete Kind cluster
make validate       # Validate manifests
make lint           # Run all linters
make test           # Run tests
make clean          # Clean temporary files
```
