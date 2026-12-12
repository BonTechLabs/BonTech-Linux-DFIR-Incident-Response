# Phase 5 — Recovery

[Return to project README](../../README.md)

Case BT-IR-001 | Controlled Linux DFIR laboratory

```mermaid
flowchart TD
 A[Validate original backup hash] --> B{Backup matches reference?}
 B -->|No| C[Stop and investigate]
 B -->|Yes| D[Restore mock app configuration]
 D --> E[Verify hash and diff]
 E --> F[Collect seven current-state snapshots]
 F --> G[Compare with original baseline]
 G --> H[Investigate deviations]
 H --> I[Validate SSH service and client connection]
 I --> J[Check logging, firewall and resources]
 J --> K[Run six monitoring rules]
 K --> L[Controlled mock file change]
 L --> M[Integrity alert]
 M --> N[Restore trusted configuration]
 N --> O[Retest monitoring]
 O --> P[Eight recovery acceptance checks]
 P --> Q{Technical validation passes?}
 Q -->|No| H
 Q -->|Yes| R[Conditional lab recovery and residual risks]
```

## Interpretation

Reported recovery checks passed 8/8. The controlled integrity alert was tested; monitoring was on demand, not continuous.

This diagram documents the training workflow; it is not live telemetry.
