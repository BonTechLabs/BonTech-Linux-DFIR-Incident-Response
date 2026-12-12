# Overall incident response lifecycle

[Return to project README](../../README.md)

Case BT-IR-001 | Controlled Linux DFIR laboratory

```mermaid
flowchart TD
 A[Preparation: establish trusted baseline] --> B[Detection and analysis: investigate indicators]
 B --> C[Containment: restrict simulated threat]
 C --> D[Eradication: remove verified artifacts]
 D --> E[Recovery: restore and validate]
 E --> F[Post-incident analysis: report and improve]
 F --> G{Closure audit and risk review}
 G -->|Pass within lab scope| H[Conditional training closure]
 G -->|Unresolved validation| B
 F -. Lessons learned .-> A
```

## Interpretation

Six-phase training workflow. Closure remains conditional; open risks are tracked separately.

This diagram documents the training workflow; it is not live telemetry.
