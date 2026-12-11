# Security automation
These are reconstructed, reviewable portfolio versions of the six lab scripts, not original forensic artifacts. They have not been executed against the original VM. Copy them into ~/BonTech-Incident-Response/scripts and run from that lab directory as the regular lab administrator. Use bash -n before execution. Do not run the entire project unattended. No script changes firewall policy or SSH settings. The inventory and audits may prompt for sudo. A successful hash verifies bytes, not evidentiary completeness. Reports should be versioned instead of overwritten after hashing.

| Script | Function |
|---|---|
| generate-logs.sh | Deterministic synthetic dataset |
| bontech-recovery-monitor.sh | Six on-demand checks and local alerts |
| bontech-recovery-validation.sh | Eight acceptance tests |
| bontech-evidence-inventory.sh | Metadata and SHA-256 inventory |
| bontech-final-report.sh | Consolidate 21 documents into 22 sections |
| bontech-closure-audit.sh | Twelve closure checks |

Monitor exit codes: 0 pass, 1 alert, 2 collection error. The monitor does not provide continuous scheduling, EDR or SIEM coverage. Validation and closure return nonzero on failed checks. Preserve both pipeline statuses when using tee.
