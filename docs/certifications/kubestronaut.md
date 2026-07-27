# Kubestronaut Learning Path

This page is the repository's central guide for earning and maintaining CNCF
Kubestronaut status.

> **Last verified:** 27 July 2026. Requirements and benefits can change. Use the
> official links under [Sources](#official-sources) before purchasing or
> scheduling an exam.

## Requirement

CNCF currently requires all five Kubernetes certifications:

| Certification | Focus | Exam style | Repository status |
|---------------|-------|------------|-------------------|
| [KCNA](kcna.md) | Kubernetes and cloud-native foundations | Knowledge-based | Foundation created |
| [CKAD](ckad.md) | Building and operating Kubernetes applications | Performance-based | In progress |
| [CKA](cka.md) | Kubernetes cluster administration | Performance-based | Planned |
| [KCSA](kcsa.md) | Kubernetes and cloud-native security foundations | Knowledge-based | Foundation created |
| [CKS](cks.md) | Securing Kubernetes clusters and workloads | Performance-based | Planned |

Passing a different combination of CNCF exams does not replace a missing exam
from this list. All five credentials must be current and active at the same
time. They do not have to be earned within one fixed period.

## Recommended Study Sequence

```text
KCNA → CKAD → CKA → KCSA → CKS
```

This sequence is a learning recommendation, not an official mandatory order:

1. **KCNA** builds the vocabulary and architecture foundations used everywhere.
2. **CKAD** develops speed with workloads, configuration, networking, and
   application troubleshooting.
3. **CKA** extends those skills into installation, lifecycle, storage,
   networking, and cluster troubleshooting.
4. **KCSA** organises the security concepts behind threat modelling, identity,
   platform protection, and compliance.
5. **CKS** applies administration and security knowledge in practical scenarios.

Someone with strong Kubernetes administration experience may prefer CKA before
CKAD. KCSA can also be studied before CKA. Keep CKS late in the path because it
assumes strong cluster-administration knowledge.

## Learning Standard for This Repository

Each track should eventually provide:

- an official-curriculum coverage matrix;
- concise study notes for every domain;
- focused exercises or review questions;
- timed drills and realistic mock exams;
- separate solutions and objective validation;
- an exam-readiness checklist;
- a last-verified date and links to official sources.

Performance-based tracks need disposable, reproducible clusters and deliberate
fault-injection scenarios. Knowledge-based tracks need scenario-driven review
questions rather than copied definitions.

## Certification Lifecycle

Linux Foundation certifications normally expire 24 months after the
certification requirements are met. Confirm the date shown in the Linux
Foundation portal and do not rely only on a local tracker.

For Kubestronaut recognition:

- all five credentials must be active simultaneously;
- CNCF processes newly eligible candidates regularly and sends onboarding
  instructions;
- candidates using multiple Linux Foundation accounts should follow the
  reconciliation guidance in the official Kubestronaut FAQ;
- if a Kubestronaut credential expires, the program FAQ explains the grace
  period and renewal consequences.

Avoid copying account identifiers, certificate IDs, or private exam information
into this public repository.

## CARE Renewal Planning

The CNCF Certification Advancement and Recertification Experience (CARE)
recognises progression to advanced certifications. As verified in July 2026:

- passing or recertifying **CKAD or CKA** can renew **KCNA**;
- passing or recertifying **CKS** can renew **KCSA**;
- passing or recertifying **CKS** can reinstate or extend **CKA**, aligning the
  CKA expiration date with the new CKS expiration date.

CARE reduces renewal overlap, but it does not remove the requirement to earn all
five certifications. Always confirm that automated updates appear correctly in
your certification account.

## Progress Tracker

Copy this table to private notes if you want to record personal dates. Do not
commit personal credential data to the repository.

| Track | Study | Mock target met | Exam passed | Active until |
|-------|-------|-----------------|-------------|--------------|
| KCNA | [ ] | [ ] | [ ] | Private |
| CKAD | [ ] | [ ] | [ ] | Private |
| CKA | [ ] | [ ] | [ ] | Private |
| KCSA | [ ] | [ ] | [ ] | Private |
| CKS | [ ] | [ ] | [ ] | Private |

## After Passing the Five Exams

The official FAQ describes automatic weekly eligibility checks followed by an
email and onboarding form. Candidates confirm profile details and accept the
Kubestronaut Standards of Excellence before recognition is completed.

Program benefits can change. Consult the program page instead of treating a
copied list in this repository as a purchasing decision.

## Kubestronaut and Golden Kubestronaut

These are different goals:

- **Kubestronaut** requires every current CNCF Kubernetes certification.
- **Golden Kubestronaut** requires every current CNCF certification plus the
  Linux Foundation Certified System Administrator (LFCS).

New generally available CNCF exams may eventually affect these paths. CNCF says
new requirements take effect no earlier than 90 days after general availability.
The current repository targets Kubestronaut first; Golden Kubestronaut is a
possible later expansion, not part of the active roadmap.

## Ethical Exam Preparation

- Do not copy, request, or publish live exam questions.
- Follow the Linux Foundation confidentiality agreement and exam rules.
- Build original scenarios from public curriculum objectives.
- Verify permitted resources and environment rules shortly before the exam.
- Treat recalled exam content as confidential, even when posted elsewhere.

## Official Sources

- [CNCF Kubestronaut program](https://www.cncf.io/training/kubestronaut/)
- [CNCF Kubestronaut FAQ](https://www.cncf.io/training/kubestronaut/kubestronaut-faq/)
- [Kubestronaut Standards of Excellence](https://www.cncf.io/training/kubestronaut/standards-of-excellence/)
- [Official CNCF curricula](https://github.com/cncf/curriculum)
- [CNCF CARE announcement](https://www.cncf.io/blog/2026/03/23/cncf-introduces-a-new-recertification-program-as-kubestronaut-community-surpasses-3500/)
- [CKS-to-CKA CARE update](https://www.cncf.io/blog/2026/06/17/expanding-care-passing-cks-can-now-extend-your-cka-certification/)
- [Linux Foundation certification documentation](https://docs.linuxfoundation.org/tc-docs/certification)
- [Certificate validity and renewal](https://docs.linuxfoundation.org/tc-docs/certification/lf-handbook2/certificates-and-certification)
- [CKA, CKAD, and CKS FAQ](https://docs.linuxfoundation.org/tc-docs/certification/faq-cka-ckad-cks)
