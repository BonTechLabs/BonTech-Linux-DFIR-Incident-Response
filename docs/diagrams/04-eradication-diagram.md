# Phase 4 — Eradication

[Return to project README](../../README.md)

Case BT-IR-001 | Controlled Linux DFIR laboratory

```mermaid
flowchart TD
 A[Recheck reported containment] --> B[PID 39285 still active on TCP 4444]
 B --> C[Verify benign Python process identity]
 C --> D[Preserve evidence and send SIGTERM]
 D --> E{Process and socket absent?}
 E -->|No| C
 E -->|Yes| F[Verify SSH port 22 remains listening]
 F --> G[Copy residual logs and PID file]
 G --> H[Verify copies and hashes]
 H --> I[Remove authorized simulation artifacts]
 I --> J[Archive disposable test account data]
 J --> K[Verify archive and remove test account]
 K --> L[Review residual ownership and legitimate access]
 L --> M[Assess SSH, firewall, Fail2ban and clock]
 M --> N[Final eradication validation]
```

## Interpretation

Corrective termination was screenshot-verified. Actual root cause was not established. Later artifact and identity removal were reported successful.

This diagram documents the training workflow; it is not live telemetry.
