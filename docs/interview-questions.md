# Interview review — BT-IR-001
Reconstructed study questions, organized by topic. Questions 19–46 follow the latter guided exercise closely; early questions are reconstructed from available context, not a verbatim transcript.

## 1. Why capture a baseline?
It records expected ports, processes and configuration so later deviations can be investigated.

## 2. Why use UTC?
Normalize time zones for correlation, but verify synchronization and retain original timestamps.

## 3. What is an integrity manifest?
A record of paths and cryptographic fingerprints used to check content consistency.

## 4. Why protect backups?
Preserve a trustworthy reference; local copies alone are not immutable.

## 5. How do you triage authentication logs?
Count outcomes, group source IPs, examine targeted identities and establish context.

## 6. What makes failures followed by success suspicious?
The pattern can indicate password guessing, but requires owner and session verification.

## 7. How does sudo change incident priority?
Potential elevated access increases impact; actual privilege use needs evidence.

## 8. What is a loopback listener?
A service bound to localhost, not directly accessible from remote hosts.

## 9. What does process ownership establish?
The effective account associated with execution, not necessarily the person who launched it.

## 10. Why are altered debug, logging and access settings important?
They can expose data, reduce visibility and weaken authorization in a real application.

## 11. What does a hash mismatch establish?
Content differs from the reference; it does not identify the actor or motive.

## 12. How do you investigate persistence?
Review scheduled tasks, services, timers, startup and authentication mechanisms with baseline context.

## 13. Why preserve evidence before containment?
Retain relevant volatile and file artifacts while balancing urgency and operational risk.

## 14. Why verify PID before termination?
PID reuse can cause an unrelated process to be stopped.

## 15. What is quarantine?
Isolate a suspicious artifact from operational use while retaining a forensic copy.

## 16. Why lock and expire a test account?
Restrict authentication paths; review sessions and other credentials separately.

## 17. Why use firewall dry-run?
Validate proposed policy syntax without changing lab access; enforcement remains untested.

## 18. Why verify SSH after containment?
Maintain legitimate administration and avoid accidental disruption.

## 19. Containment versus eradication?
Containment limits impact; eradication removes verified threat artifacts and addresses causes.

## 20. What if a reportedly terminated process still exists?
Reopen investigation, verify identity and state, preserve evidence, remediate and retest.

## 21. Sleeping versus terminated process?
Sleeping processes still exist and can retain sockets; terminated processes no longer execute.

## 22. Why preserve residual artifacts?
They may support scope, timeline and root cause analysis; verify copies before operational removal.

## 23. Why investigate files and sessions before account deletion?
Deletion does not necessarily remove every owned file, process or access mechanism.

## 24. IOC versus attack vector versus root cause?
IOC is observable evidence, vector is a method of access, root cause is an enabling weakness.

## 25. What proves eradication?
Verified absence of identified artifacts, persistence review, baseline and service checks, and documented residual risks.

## 26. Why verify backups before recovery?
A compromised or corrupt backup can reintroduce problems; check provenance and content.

## 27. Do baseline differences mean recovery failed?
No; investigate deviations and distinguish authorized changes from suspicious ones.

## 28. How validate operational readiness?
Test integrity, services, network connectivity, authentication, resources, logs and security controls.

## 29. Why monitor after recovery?
Detect recurrence or previously missed persistence; validate detection rules.

## 30. How did Bash support recovery?
Six rules with timestamped logs, alert counters, exit codes and a controlled integrity test.

## 31. Can technical checks alone authorize production?
No; assess residual risks, business impact and stakeholder approval.

## 32. How reconstruct inconsistent timestamps?
Preserve originals, normalize UTC, assess clock offsets, correlate and disclose uncertainty.

## 33. Correlation versus causation?
Related observations do not establish a causal chain without supporting evidence.

## 34. What is chain of custody?
Documented handling, collection, transfer, examination and storage history.

## 35. Do matching hashes establish custody?
No; they verify matching bytes, not provenance or handling accountability.

## 36. How communicate business impact?
Translate technical findings into potential confidentiality, integrity, availability and business consequences.

## 37. Is every privileged login critical?
Not automatically; prioritize urgently and assess asset, scope, activity and impact.

## 38. What response metrics matter?
TTD, TTA, TTC, TTR, coverage, false positives, recurrence and evidence quality; define reliable measurement points.

## 39. Describe a failed response action.
Reported termination was contradicted by PID and socket evidence. Reinvestigation and SIGTERM verified removal while SSH remained available.

## 40. Purpose of lessons learned?
Identify response weaknesses, assign improvements and verify effectiveness without blame.

## 41. How prioritize hardening?
Assess likelihood, impact, asset criticality and compensating controls; validate changes with rollback.

## 42. Corrective versus preventive action?
Corrective fixes an identified problem; preventive reduces likelihood of future incidents.

## 43. Executive versus technical reporting?
Executive communicates business impact and decisions; technical records methods, evidence and limitations.

## 44. What makes forensic reporting credible?
Accurate, reproducible, evidence-driven findings with provenance, timestamps and transparent limitations.

## 45. What enables incident closure?
Verified response and recovery, preserved evidence, report review, risk acceptance and appropriate approval.

## 46. Can recommendations remain open after closure?
Yes if they do not require ongoing incident response and are accepted, assigned and tracked.

