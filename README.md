# BonTech Linux Digital Forensics & Incident Response

**Case BT-IR-001 | Ubuntu / Hyper-V | Guided practical laboratory | December 2026**

An end-to-end, evidence-driven Linux incident response exercise covering preparation, detection and analysis, containment, eradication, recovery and post-incident analysis. This is a controlled simulation, not a production breach.

## Project navigation

| Phase | Documentation |
|---|---|
| 1 | [Preparation and baselining](phases/01-preparation.md) |
| 2 | [Detection and analysis](phases/02-detection-analysis.md) |
| 3 | [Containment](phases/03-containment.md) |
| 4 | [Eradication](phases/04-eradication.md) |
| 5 | [Recovery](phases/05-recovery.md) |
| 6 | [Post-incident analysis and closure](phases/06-post-incident.md) |

[Executive and technical case analysis](reports/case-study.md) · [Evidence verification and limitations](evidence-public/README.md) · [Automation scripts](scripts/README.md) · [Interview preparation](docs/interview-questions.md) · [Architecture](docs/architecture.md)

## Incident response diagrams

Each diagram renders directly on GitHub using Mermaid. The diagrams show the controlled laboratory workflow, including validation gates and the corrective containment investigation.

- [Overall incident response lifecycle](docs/diagrams/00-overall-incident-response-lifecycle.md)
- [Phase 1 — Preparation](docs/diagrams/01-preparation-diagram.md)
- [Phase 2 — Detection and analysis](docs/diagrams/02-detection-analysis-diagram.md)
- [Phase 3 — Containment](docs/diagrams/03-containment-diagram.md)
- [Phase 4 — Eradication](docs/diagrams/04-eradication-diagram.md)
- [Phase 5 — Recovery](docs/diagrams/05-recovery-diagram.md)
- [Phase 6 — Post-incident analysis](docs/diagrams/06-post-incident-analysis-diagram.md)
- [Master laboratory architecture](docs/diagrams/07-lab-architecture-diagram.md)

## Results

| Metric | Result |
|---|---:|
| Synthetic authentication events | 2,000 |
| Successful / failed | 1,802 / 198 |
| Suspicious source failures / success | 35 / 1 |
| Synthetic activity window | 17m 30s |
| Original baseline files | 11 |
| Mock configuration changes | 3 |
| Monitoring checks | 6 |
| Recovery checks reported passed | 8/8 |
| Closure checks reported passed | 12/12 |
| Corrective recommendations | 10 open (4 high, 6 medium) |
| Instructor assessment | 92/100, informal guided training |

The original service termination was prematurely reported successful. Subsequent process and socket evidence showed it remained active. Corrective SIGTERM and revalidation confirmed its absence and preservation of SSH. This is a central lesson in evidence-driven response.

## Reproduction and safety

Use a disposable Ubuntu VM under your control, preferably with a snapshot and console access. The phase guides group commands by objective; do not run them as one unattended batch. Scripts are reconstructed portfolio versions, not byte-for-byte copies of the VM files. Read the instructions before use. Use only synthetic logs, a loopback HTTP listener and a dedicated disposable identity. Never remove legitimate accounts or change real firewall/SSH policy during this exercise.

## Evidence status

Some findings were verified in screenshots; later steps were self-reported. The final report line count and manifest count were not recorded. The evidence inventory count of 35 was reported and its exact reconciliation is not available. The case is conditionally closed for training only. No actual external intrusion, customer exposure or production outage was demonstrated. Synthetic log timestamps and real lab actions are not causally linked. Raw host evidence, account archives, private keys and unredacted screenshots are deliberately excluded from this public repository.
