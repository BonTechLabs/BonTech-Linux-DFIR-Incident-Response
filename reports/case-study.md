# BT-IR-001 — Executive and technical case study

## Executive overview
A controlled Ubuntu incident response exercise investigated a synthetic privileged login pattern, a benign loopback HTTP process and three intentionally altered mock configuration values. All six phases were completed as reported. Eight recovery and twelve closure checks were reported successful. Conditional laboratory recovery and closure were recommended, not production authorization. Six residual risks and ten corrective actions remain open. No external intrusion, financial loss, real data disclosure or production downtime was demonstrated.

## Timeline and analysis
| Event | Time / result | Provenance |
|---|---|---|
| Synthetic first suspicious failure | 2026-12-05 12:04:30 UTC | generated dataset |
| Synthetic last suspicious failure | 12:21:30 UTC | generated dataset |
| Synthetic password success | 12:22:00 UTC | generated dataset |
| Suspicious activity duration | 1,050 seconds | synthetic window |
| Recreated benign HTTP listener | Dec 7, PID 39285, loopback 4444 | screenshot |
| Mock file changed | Dec 11, three values | screenshot, host clock |
| Corrective termination | PID absent; port 4444 absent; SSH 22 listening | screenshot |
| Recovery and closure | reported complete Dec 11 | self-report |

Synthetic authentication records and later lab artifacts were independently generated. No causal connection or confirmed real initial access mechanism. Host clock unsynchronized; do not calculate real response durations from these timestamps.

## Authentication statistics
2,000 records; 198 failures (9.9%), 1,802 successes (90.1%). Of failures, 35 (17.68%) originated from the suspicious documentation IP. One accepted password event followed. The account had broad sudo privileges, increasing hypothetical impact. Current password authentication was later reported disabled, public key enabled; this does not invalidate the synthetic scenario or prove real compromise.

## Host investigation and corrective containment
The Python HTTP service was intentionally bound to 127.0.0.1:4444, not externally exposed. PID 39285 had PPID 1, state S, and FD 3 for its socket. The original termination was reported prematurely. The investigator reopened containment, verified process identity and executed SIGTERM. Subsequent screenshot showed no process entry and no 4444 listener; SSH was still listening on IPv4 and IPv6. Exact cause of the initial discrepancy is unknown. A PID may be reused; never kill based on a stale PID file.

## Configuration integrity
| Setting | Original | Modified |
|---|---|---|
| debug | false | true |
| logging | enabled | disabled |
| access_level | restricted | unrestricted |
The screenshot demonstrated the original manifest failed against the modified file. Three values changed. The modified evidence copy was separately hashed. Quarantine, restoration and post-recovery integrity were later reported successful. These were inert settings, not a live application.

## CIA and severity
Confidentiality: possible exposure if equivalent settings were applied in production; no actual disclosure demonstrated.
Integrity: confirmed modification within the mock file.
Availability: potential disruption if privileged misuse occurred; legitimate SSH listener preserved during verified termination and end-to-end SSH later reported successful.
Accountability: mock logging disabled; no actual logging interruption established.
Proposed scenario severity High/P2, likelihood 4/5 x impact 4/5 = 16/25; qualitative training model, not measured probabilities.

## Response effectiveness
Original proposed category scores total 725/8 = 90.625%. Containment 80 and evidence management 85 were the lowest. Final instructor grade 92/100 (six phase scores 95,90,85,95,97,90). These are subjective training grades, not formal certifications or operational KPIs.
TTD, TTA, TTC, TTR and dwell time not reliably established. Mean metrics require multiple comparable incidents. The 17m30s synthetic activity window is not MTTR.
Recovery monitor six rules: absent 4444, present 22, mock file hash, removed test identity, journald service, baseline integrity. Controlled comment insertion triggered the integrity alert; restoration cleared it as reported. Other rules were not positively exercised.

## Residual risk register (all open)
| ID | Risk | Priority | Recommended control |
|---|---|---|---|
| R-001 | Reported root SSH login allowed | High | Review and safely restrict with rollback |
| R-002 | Clock unsynchronized | Medium | Reliable NTP and offset validation |
| R-003 | Local-only evidence | High | Protected off-host storage |
| R-004 | On-demand monitoring | Medium | Scheduled monitoring and escalation |
| R-005 | Incomplete persistence investigation | High | Expand collection and review |
| R-006 | Firewall dry-run only | Medium | Test enforcement in isolated VM |

## Lessons learned
1. Verify process and listener absence independently.
2. Synchronize clocks and retain raw time references.
3. Protect evidence off-host.
4. Record custody events at collection time.
5. Validate actual firewall enforcement in an isolated environment.
6. Broaden persistence detection.
7. Schedule monitoring and establish escalation.
8. Review privileged SSH access.
9. Separate synthetic events from real collection timestamps.
10. Maintain alternate admin access and rollback procedures.

## Improvement roadmap
Days 1–7 (proposed): privileged access review, evidence storage, persistence coverage. Days 8–30: central logging, NTP, firewall verification, privileges, scheduling. Days 31–90: continuous integrity monitoring, integrated detection, playbooks, custody procedures and retest. Assign accountable owners, due dates, acceptance tests and rollback. No changes were implemented as part of this reporting exercise.

## Evidence and disposition
35 files reportedly inventoried, reconciliation not available. Custody register retrospective, local storage not immutable. Original report count entered as 10, inconsistent with structure; reported corrected later but final line and manifest counts missing. Case status: conditional training closure, pending quantitative verification. Retain original artifacts privately. This public case study is a reconstruction, not an original VM report.
