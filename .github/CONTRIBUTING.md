# Contributing to Cloud Native Lab

Thank you for your interest in contributing to this repository.
This guide explains the conventions, standards and workflow for contributions.

## Naming Conventions

- Use **lowercase kebab-case** for all directory and file names
- Examples: `my-lab/`, `config-map.yaml`, `validate.sh`
- Do not use spaces, underscores, or camelCase in file or directory names

## Lab Structure

Every lab must contain at minimum:

```text
lab-name/
├── README.md         # Objective, instructions, validation, cleanup
├── namespace.yaml    # Kubernetes namespace for the exercise
├── resources.yaml    # Kubernetes resources (or split into individual files)
├── validate.sh       # Validation commands
└── cleanup.sh        # Cleanup commands
```

Refer to the [lab README template](../docs/templates/lab-readme-template.md)
for the expected structure.

## Validation

Before submitting a pull request:

1. Verify Kubernetes YAML indentation is correct
2. Verify that selector labels match Pod template labels
3. Verify that Services target the correct ports
4. Run `bash validate.sh` from within the lab directory
5. Run `bash scripts/validate-manifests.sh` from the repository root
6. Run `make lint` to check Markdown, YAML and shell scripts

## Documentation Expectations

- Every lab must have a complete `README.md`
- Every top-level directory must have a `README.md`
- Markdown must pass `markdownlint` with the `.markdownlint.json` configuration
- Use clear, professional English
- Explain _why_, not just _what_

## Safe Scripting

- All Bash scripts must begin with `#!/usr/bin/env bash`
- Use `set -euo pipefail` in all scripts
- Scripts must not silently delete unrelated resources
- Cleanup scripts must only delete resources created by the specific lab
- Validate that required tools are present before using them

## No Secrets

- Never commit secrets, credentials, API keys, passwords, or tokens
- Use obviously fake placeholder values such as `REPLACE_ME` or `<your-value-here>`
- Kubernetes Secret manifests must use placeholder values only

## Small Pull Requests

- Keep pull requests focused on a single lab or feature
- Do not mix unrelated changes in the same pull request
- Add a clear description explaining the purpose of the changes

## Proposing a New Lab

To propose a new lab:

1. Open an issue using the **Lab Proposal** template
2. Describe the objective, target audience, and prerequisites
3. Wait for feedback before implementing
4. Follow the lab structure requirements above
5. Submit a pull request referencing the issue

## Commit Messages

Use clear, imperative commit messages:

```text
Add multi-container Pod lab for CKAD application design
Fix namespace mismatch in rolling-update lab
Update kubectl cheatsheet with rollout commands
```

## Code of Conduct

All contributors must adhere to the [Code of Conduct](../CODE_OF_CONDUCT.md).
