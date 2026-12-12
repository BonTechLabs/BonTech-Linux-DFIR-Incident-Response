# Phase 1 — Preparation

[Return to project README](../../README.md)

Case BT-IR-001 | Controlled Linux DFIR laboratory

```mermaid
flowchart TD
 A[Ubuntu lab and SSH access] --> B[Create project directories]
 B --> C[Collect normal system state]
 C --> D[System and time configuration]
 C --> E[Interfaces, routes and sockets]
 C --> F[Processes, services and login records]
 D --> G[11 baseline files]
 E --> G
 F --> G
 G --> H[Generate SHA-256 manifest]
 H --> I{Verify hashes}
 I -->|Pass| J[Create and verify backup]
 I -->|Fail| K[Investigate discrepancy]
 K --> I
 J --> L[Restrict permissions and retain baseline]
```

## Interpretation

The baseline records expected behavior. Local backups and permissions do not establish immutable evidence; clock synchronization remained unresolved.

This diagram documents the training workflow; it is not live telemetry.
