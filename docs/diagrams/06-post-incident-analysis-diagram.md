# Phase 6 — Post-incident analysis

[Return to project README](../../README.md)

Case BT-IR-001 | Controlled Linux DFIR laboratory

```mermaid
flowchart TD
 A[Reconstruct synthetic event timeline] --> B[Separate actual collection timestamps]
 B --> C[Inventory evidence and record custody]
 C --> D[Assess CIA impact and scenario severity]
 D --> E[Review response effectiveness]
 E --> F[Document containment discrepancy and lessons]
 F --> G[Ten corrective actions: four high, six medium]
 G --> H[Executive summary and technical report]
 H --> I[Check report completeness and hashes]
 I --> J[Run twelve closure audit checks]
 J --> K{Review evidence and residual risks}
 K -->|Incomplete| L[Resolve or document gaps]
 L --> I
 K -->|Accepted within training scope| M[Conditional case closure]
 M --> N[Retain private evidence and track open actions]
```

## Interpretation

Closure checks were reported passed. Final report line count and manifest count were not recorded. No actual production loss was established.

This diagram documents the training workflow; it is not live telemetry.
