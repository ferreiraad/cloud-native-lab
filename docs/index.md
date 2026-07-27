# Cloud Native Lab

Cloud Native Lab is a hands-on learning environment for Kubernetes,
cloud-native engineering, and the five certifications required for CNCF
Kubestronaut recognition.

![The five-stage Kubestronaut learning journey](diagrams/kubestronaut-journey.svg)

## Start Here

1. Read the [Kubestronaut learning path](certifications/kubestronaut.md).
2. Choose the certification matching your current experience.
3. Use the source repository for executable labs and validation scripts.
4. Practise under time limits before attempting performance-based exams.
5. Verify current requirements against the official sources before booking.

## Recommended Path

| Stage | Track | Primary outcome |
|-------|-------|-----------------|
| 1 | [KCNA](certifications/kcna.md) | Understand Kubernetes and cloud-native foundations |
| 2 | [CKAD](certifications/ckad.md) | Build and troubleshoot Kubernetes applications |
| 3 | [CKA](certifications/cka.md) | Administer and troubleshoot Kubernetes clusters |
| 4 | [KCSA](certifications/kcsa.md) | Understand cloud-native security principles |
| 5 | [CKS](certifications/cks.md) | Secure clusters, workloads, and supply chains |

The order is a recommendation, not an official requirement. All five
certifications must be active simultaneously for Kubestronaut recognition.

## Documentation and Labs

This MkDocs site is the canonical home for long-form guidance, certification
paths, source references, and study navigation. Lab directories keep short
READMEs beside executable files so an exercise remains usable from a terminal.

Use the **Source repository** link in the header to browse or clone the labs.

## Run the Documentation Locally

```bash
./scripts/docs-serve.sh
```

The development server is available at `http://127.0.0.1:8000/` by default.
On first use, the script creates an isolated `.venv-docs` environment and
installs the pinned documentation dependencies automatically.
Additional MkDocs options can be passed to the script, for example:

```bash
./scripts/docs-serve.sh --dev-addr 0.0.0.0:9000
```
