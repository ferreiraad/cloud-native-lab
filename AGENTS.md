# AGENTS.md

## Repository Purpose

This repository is a hands-on learning environment for cloud-native engineering
and CNCF certification preparation. Its primary certification goal is the
Kubestronaut path:

1. Kubernetes and Cloud Native Associate (KCNA)
2. Certified Kubernetes Application Developer (CKAD)
3. Certified Kubernetes Administrator (CKA)
4. Kubernetes and Cloud Native Security Associate (KCSA)
5. Certified Kubernetes Security Specialist (CKS)

All five certifications must be active simultaneously for CNCF Kubestronaut
recognition. Certification requirements and curricula can change. Verify
time-sensitive exam information against official CNCF or Linux Foundation
sources before updating certification guidance.

The repository also explores Linux, containers, networking, Go, observability,
GitOps, security, and CNCF projects. Those areas support certification study
and practical cloud-native competence; they are not all required for the
standard Kubestronaut designation.

## Current State

- CKAD is the active certification track and contains the first executable labs.
- CKA and CKS are planned and currently contain introductory documentation.
- KCNA and KCSA foundations exist and need curriculum-mapped content.
- Many non-certification directories are intentional scaffolds with short
  placeholder READMEs.
- The long-term plan is tracked in `roadmap.md`.

Do not mark a lab, domain, phase, or certification track complete unless its
content, validation, and documentation are genuinely usable.

## Repository Map

| Path | Purpose |
|------|---------|
| `certifications/` | Exam-specific curriculum, exercises, timed practice, and mock exams |
| `kubernetes-labs/` | Reusable Kubernetes exercises outside a single exam track |
| `linux-labs/` | Linux administration foundations |
| `container-labs/` | Images, runtimes, builds, and container security |
| `networking-labs/` | Network fundamentals and cloud-native networking |
| `security-labs/` | Kubernetes, supply-chain, policy, and runtime security |
| `observability-labs/` | Metrics, logs, traces, alerting, and telemetry |
| `gitops-labs/` | Argo CD, Flux, and promotion/repository patterns |
| `go-labs/` | Go foundations and Kubernetes API tooling |
| `cncf-labs/` | CNCF landscape and project exploration |
| `docs/` | Cheatsheets, diagrams, templates, notes, and references |
| `scripts/` | Repository-level setup, validation, and cleanup utilities |
| `tests/` | Manifest, smoke, and integration testing |

## Lab Conventions

Use lowercase kebab-case names. A runnable Kubernetes lab normally contains:

```text
lab-name/
├── README.md
├── namespace.yaml
├── resources.yaml
├── validate.sh
└── cleanup.sh
```

Resources may be split into clearly named YAML files when that improves the
exercise. Follow `docs/templates/lab-readme-template.md` and the conventions in
`.github/CONTRIBUTING.md`.

Each lab README should explain:

- the objective and realistic scenario;
- learning outcomes and prerequisites;
- the task without immediately revealing the solution;
- commands or manifests used after the exercise section;
- validation and the expected result;
- troubleshooting and safe cleanup;
- optional challenges for deeper practice.

Certification labs should also identify their exam, curriculum domain, and
objective. Prefer several focused exercises over one large demonstration.

## Safety and Isolation

- Labs target disposable local clusters such as Kind, Minikube, or k3d.
- Use a dedicated namespace for namespaced lab resources.
- Cleanup scripts must remove only resources created by their lab.
- Never include genuine credentials, tokens, certificates, or personal data.
- Use obvious placeholders for Kubernetes Secrets and examples.
- Do not assume examples are production-ready.
- Do not commit generated binaries, cluster credentials, logs, or build output.

Preserve unrelated user changes and untracked learning notes. Do not rewrite or
delete them as part of another task.

## Shell and Manifest Standards

- Bash scripts start with `#!/usr/bin/env bash` and use `set -euo pipefail`.
- Keep scripts compatible with the documented host environments. macOS ships
  Bash 3.2 by default, so avoid Bash 4-only features unless the prerequisite is
  explicitly documented.
- Quote variables and make destructive targets explicit.
- Kubernetes selectors must match Pod-template labels.
- Pin container images deliberately and avoid mutable tags in assessed labs
  when reproducibility matters.
- Prefer stable Kubernetes APIs unless a lab explicitly teaches migration or
  deprecation.
- Explain exceptions to schema validation instead of broadly suppressing them.

## Validation

Before considering a change complete, run the checks relevant to it:

```bash
make check
make validate
make lint
make test
```

For a runnable lab, also create or select the intended local cluster, execute
the lab instructions, run its `validate.sh`, and run its `cleanup.sh`.

Some lint targets skip checks when their tools are not installed. A skipped
check is not proof that the files pass. Report skipped or unavailable checks in
the handoff.

## Documentation and Visuals

- Use clear professional English and explain why a concept matters.
- Keep Markdown compatible with `.markdownlint.json`.
- Store repository-native diagrams in `docs/diagrams/`.
- SVG diagrams must include a `<title>`, a useful `<desc>`, and readable text.
- Prefer relative Markdown links so documentation works on GitHub and locally.
- When status appears in both a diagram and Markdown, update both together.

The Kubestronaut journey graphic is
`docs/diagrams/kubestronaut-journey.svg`.

## MkDocs

MkDocs is the canonical home for long-form documentation. Add site pages under
`docs/` and include canonical pages in `nav` within `mkdocs.yml`. Keep the root
README concise and retain lab-level READMEs only when they are needed to run,
validate, troubleshoot, or clean up that lab.

Install pinned dependencies from `requirements-docs.txt`. Validate documentation
changes with:

```bash
make docs-build
```

Strict builds must pass without navigation, link, or configuration warnings.

## Certification Content

Use the official CNCF curriculum repository and Linux Foundation exam pages as
the source of truth. Record the curriculum or Kubernetes version when it
materially affects a lab. Do not copy live exam questions or present recalled
exam content as practice material.

Recommended standard for each certification track:

- a curriculum-to-lab coverage matrix;
- domain weighting and progress tracking;
- focused study notes;
- executable or scenario-based exercises;
- timed practice;
- at least two realistic mock exams;
- separate solutions or answer keys;
- an exam-readiness checklist;
- links to official sources and a last-verified date.

CKS depends on CKA certification eligibility. Keep prerequisites and certificate
renewal guidance current, but avoid hard-coding volatile pricing, exam duration,
or policies without a verification date and source.

## Scope Discipline

Keep changes focused. When adding a lab, do not fill unrelated placeholder
directories. When changing a shared convention, update the template,
contribution guidance, and representative examples together if needed.

Prefer correcting misleading completion claims over inflating progress.
