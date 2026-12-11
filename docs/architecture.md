# Architecture and results
```mermaid
flowchart TD
 W[Windows 11 / PowerShell] -->|SSH TCP 22| U[Disposable Hyper-V Ubuntu VM]
 U --> B[Baseline and backup]
 U --> L[Synthetic auth logs]
 U --> P[Loopback HTTP service and mock config]
 B --> D[Detection and analysis]
 L --> D
 P --> D
 D --> C[Containment and quarantine]
 C --> E[Eradication]
 E --> R[Trusted mock recovery]
 R --> M[On-demand Bash monitoring]
 D --> F[Private forensic evidence]
 C --> F
 E --> F
 R --> F
 M --> F
 F --> A[Reports and closure audit]
 A --> S[Redacted public portfolio]
```
```mermaid
pie showData
 title Synthetic authentication outcomes
 "Public key success" : 1801
 "Password failure" : 198
 "Password success" : 1
```
```mermaid
pie showData
 title Open security recommendations
 "High" : 4
 "Medium" : 6
```
Monitoring controlled test: initial 0 alerts → mock file changed 1 alert → restored 0 alerts (reported). Private addresses and raw host configuration intentionally omitted.
