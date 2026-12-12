# Phase 3 — Containment

[Return to project README](../../README.md)

Case BT-IR-001 | Controlled Linux DFIR laboratory

```mermaid
flowchart TD
 A[Preserve pre-containment evidence] --> B[Verify simulation PID and socket]
 A --> C[Verify modified file copy]
 A --> D[Inspect disposable test identity]
 A --> E[Inspect firewall policy]
 B --> F[Targeted process termination attempt]
 C --> G[Quarantine mock config and hash]
 D --> H[Lock and expire test identity]
 E --> I[Inbound and outbound UFW dry-run]
 F --> J{Process and port absent?}
 J -->|No or uncertain| K[Reopen investigation]
 K --> L[Corrective remediation in Phase 4]
 J -->|Yes| M[Verify SSH listener remains]
 G --> M
 H --> M
 I --> M
 L --> M
 M --> N[Preserve containment results]
```

## Interpretation

The initial termination report was contradicted by later evidence. Firewall changes were simulated, not enforced. Never restrict the legitimate administrator.

This diagram documents the training workflow; it is not live telemetry.
