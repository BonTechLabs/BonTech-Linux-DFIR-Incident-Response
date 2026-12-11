# Public evidence register
This is a text-only reconstruction of observed findings, not the original evidence or screenshot bytes. No credentials, private keys, full journals, user-home archives or unredacted host inventory are published.

| Reference | Artifact / observation | Verification |
|---|---|---|
| EV-01 | Eleven original baseline hashes | observed in earlier exercise |
| EV-02 | Synthetic authentication summary, 198 failures and 1802 successes | screenshot / reported |
| EV-03 | Source IP 35 failures, 1 success | screenshot / reported |
| EV-04 | PID 39285, PPID 1, state S, loopback TCP 4444 | screenshot |
| EV-05 | Three config changes, original manifest FAILED | screenshot |
| EV-06 | Persistence report hash OK, empty authorized_keys observed | screenshot; scope incomplete |
| EV-07 | Original containment report contradicted by live process | screenshot |
| EV-08 | Corrective SIGTERM; no PID, no 4444; SSH 22 present | screenshot |
| EV-09 | Artifact and test identity removal | self-report |
| EV-10 | Recovery, monitoring and eight acceptance checks | self-report |
| EV-11 | Timeline and 35-file inventory | self-report; count reconciliation unavailable |
| EV-12 | Four high, six medium, ten open corrective actions; three reports hash OK | screenshot |
| EV-13 | Technical report and twelve closure checks | self-report; actual counts missing |

## Private evidence management
Retain original logs, manifests, raw screenshots and account archives on protected storage. Record original source, collector, time basis, tool, hash, handling and transfer history. Use permanent IDs; do not reuse point-in-time inventory IDs. Check original manifest before processing. Create a derivative redacted copy for public use; hash it separately. Do not imply a derivative retains the original hash. Do not fabricate custody or missing results.

## Outstanding verification
On the VM:
```bash
cd ~/BonTech-Incident-Response
wc -l reports/final/DFIR-technical-report.txt
grep -E 'Technical report lines:|Source documents included:|Numbered sections:|Manifests checked:|Passed checks:|Failed checks:' reports/final/closure-audit.txt
```
Store results privately and publish only approved summary. No direct VM access was available during portfolio compilation.
