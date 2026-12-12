# Master laboratory architecture

[Return to project README](../../README.md)

Case BT-IR-001 | Controlled Linux DFIR laboratory

```mermaid
flowchart TD
 A[Windows 11 workstation] -->|SSH TCP 22| B[Ubuntu VM on Hyper-V]
 B --> C[BonTech Incident Response workspace]
 C --> D[Baseline and backups]
 C --> E[Synthetic logs]
 C --> F[Independent simulation artifacts]
 C --> G[Forensic evidence and quarantine]
 C --> H[Bash automation scripts]
 C --> I[Recovery snapshots and monitoring]
 C --> J[Incident reports]
 E --> K[Authentication analysis]
 F --> L[Process and file investigation]
 K --> G
 L --> G
 D --> I
 H --> I
 G --> J
 I --> J
 J --> M[Redacted public GitHub portfolio]
```

## Interpretation

Logical architecture of the completed CLI lab. The planned Streamlit dashboard is a separate extension and is not depicted as deployed.

This diagram documents the training workflow; it is not live telemetry.
