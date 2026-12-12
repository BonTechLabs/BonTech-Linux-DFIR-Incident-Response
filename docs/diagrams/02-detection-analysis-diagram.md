# Phase 2 — Detection and analysis

[Return to project README](../../README.md)

Case BT-IR-001 | Controlled Linux DFIR laboratory

```mermaid
flowchart TD
 A[2000 synthetic authentication events] --> B[grep and awk analysis]
 B --> C[1802 successes and 198 failures]
 B --> D[Group failures by IP]
 D --> E[203.0.113.45: 35 failures then one success]
 E --> F[17m 30s synthetic activity window]
 F --> G[Assess sudo privileges and potential impact]
 H[Independent benign Python simulation] --> I[Inspect PID, owner, PPID and socket]
 I --> J[Loopback TCP 4444 listener]
 K[Independent mock config modification] --> L[SHA-256 and diff]
 L --> M[Three changed values]
 G --> N[Correlate evidence without assuming causation]
 J --> N
 M --> N
 N --> O[Review persistence indicators]
 O --> P[Preserve evidence and classify scenario High P2]
```

## Interpretation

Synthetic authentication and independently created artifacts are separate evidence streams. No actual external intrusion or causal link was established.

This diagram documents the training workflow; it is not live telemetry.
