# Phase 6 — Post-incident analysis and closure
## Timeline
```bash
mkdir -p reports/timeline
sha256sum -c evidence/auth-original.sha256
awk '$9=="203.0.113.45"' evidence/auth-original.log | sort -k1,1 > reports/timeline/authentication-timeline.txt
wc -l reports/timeline/authentication-timeline.txt
grep -c 'Failed password' reports/timeline/authentication-timeline.txt
grep 'Accepted password' reports/timeline/authentication-timeline.txt
START=$(head -n 1 reports/timeline/authentication-timeline.txt | awk '{print $1}')
END=$(tail -n 1 reports/timeline/authentication-timeline.txt | awk '{print $1}')
DURATION=$(( $(date -d "$END" +%s) - $(date -d "$START" +%s) ))
echo "$((DURATION/60)) minutes $((DURATION%60)) seconds"
grep -HnE '^(Mon|Tue|Wed|Thu|Fri|Sat|Sun)[[:space:]].*UTC' evidence/*.txt > reports/timeline/investigation-timestamps.txt
```
Create incident-timeline-summary.txt from case study timeline; label synthetic vs collection times. Hash timeline documents:
```bash
sha256sum reports/timeline/*.txt > evidence/incident-timeline.sha256
sha256sum -c evidence/incident-timeline.sha256
```
## Evidence management
```bash
mkdir -p reports/evidence-management
find evidence -type f | sort
find evidence -type f | wc -l
find evidence -type f -name '*.sha256' | wc -l
du -sh evidence
find evidence -type f -empty
sudo find evidence -type f -ls
bash -n scripts/bontech-evidence-inventory.sh
chmod 700 scripts/bontech-evidence-inventory.sh
./scripts/bontech-evidence-inventory.sh | tee reports/evidence-management/evidence-inventory.txt
echo "${PIPESTATUS[@]}"
tail -n 6 reports/evidence-management/evidence-inventory.txt
grep -c '^Evidence ID:' reports/evidence-management/evidence-inventory.txt
sudo find evidence quarantine baseline recovery/current-state -type f | wc -l
```
Record actual count; original reported 35, reconciliation unavailable. Create chain-of-custody.txt with custodian, source, storage, handling, access, transfers and limitations. Do not fabricate historical timestamps.
```bash
printf 'TIMESTAMP_UTC | OPERATOR | ACTION | EVIDENCE | PURPOSE\n' > reports/evidence-management/custody-activity.log
printf '%s | %s | INVENTORY | Evidence repository | Post-incident review\n' "$(date -u '+%Y-%m-%dT%H:%M:%SZ')" "$(whoami)" >> reports/evidence-management/custody-activity.log
sha256sum scripts/bontech-evidence-inventory.sh reports/evidence-management/evidence-inventory.txt reports/evidence-management/chain-of-custody.txt reports/evidence-management/custody-activity.log > evidence/evidence-management.sha256
sha256sum -c evidence/evidence-management.sha256
```
## Business impact and statistics
```bash
mkdir -p reports/impact-assessment
awk '{total++; if($4=="Failed") f++; if($4=="Accepted") a++; if($9=="203.0.113.45" && $4=="Failed") sf++; if($9=="203.0.113.45" && $4=="Accepted") sa++} END {print "Total:",total; print "Failures:",f; print "Successes:",a; print "Suspicious failures:",sf; print "Suspicious successes:",sa; if(total)printf "Failure rate: %.2f%%\n",100*f/total; if(f)printf "Suspicious share: %.2f%%\n",100*sf/f}' evidence/auth-original.log | tee reports/impact-assessment/incident-statistics.txt
```
Create business-impact.txt from case study CIA assessment. Scenario risk 4 x 4 = 16/25 High P2; proposed qualitative scale. No demonstrated actual loss.
```bash
sha256sum reports/impact-assessment/*.txt > evidence/business-impact.sha256
sha256sum -c evidence/business-impact.sha256
```
## Response effectiveness
```bash
mkdir -p reports/response-effectiveness
cat evidence/corrective-containment.txt
cat evidence/process-eradication.txt
diff -u evidence/corrective-containment.txt evidence/process-eradication.txt
tail -n 12 reports/final-recovery-validation.txt
grep -E '\[(ALERT|SUMMARY)\]' evidence/recovery-monitor-test.txt
cat reports/residual-risks.txt
```
Copy portfolio response-scores.csv to reports/response-effectiveness/. Create response-assessment.txt from case study lessons and metrics.
```bash
awk -F, 'NR>1{total+=$2;n++} END{if(n)printf "Categories: %d; total: %d; average: %.2f%%\n",n,total,total/n}' reports/response-effectiveness/response-scores.csv
awk -F, 'NR>1 && $2<90{print $1 ": " $2}' reports/response-effectiveness/response-scores.csv
tail -n +2 reports/response-effectiveness/response-scores.csv | sort -t, -k2,2nr
sha256sum reports/response-effectiveness/*.txt reports/response-effectiveness/*.csv > evidence/response-effectiveness.sha256
sha256sum -c evidence/response-effectiveness.sha256
```
TTD, TTA, TTC, TTR cannot be reliably calculated. Mean metrics need multiple cases; 17m30s is the synthetic event window only.
## Lessons and hardening
```bash
mkdir -p reports/lessons-learned reports/security-hardening
# Populate lessons-learned.txt, hardening-roadmap.txt from case study.
# Copy corrective-actions.csv from portfolio reports into reports/security-hardening/.
awk -F, 'NR>1 && $3=="High"{print $1 ": " $2}' reports/security-hardening/corrective-actions.csv
awk -F, 'NR>1{count[$3]++} END{for(p in count)print p ": " count[p]}' reports/security-hardening/corrective-actions.csv
awk -F, 'NR>1 && $5=="Open"{n++} END{print "Open corrective actions:",n+0}' reports/security-hardening/corrective-actions.csv
sha256sum reports/lessons-learned/lessons-learned.txt reports/security-hardening/corrective-actions.csv reports/security-hardening/hardening-roadmap.txt > evidence/security-improvement.sha256
sha256sum -c evidence/security-improvement.sha256
```
## Final reporting and closure
```bash
mkdir -p reports/final
# Create executive-summary.txt using the case study executive overview.
bash -n scripts/bontech-final-report.sh
chmod 700 scripts/bontech-final-report.sh
./scripts/bontech-final-report.sh > reports/final/DFIR-technical-report.txt
echo $?
wc -l reports/final/DFIR-technical-report.txt
grep -c '^Source document:' reports/final/DFIR-technical-report.txt
grep -Ec '^[0-9]{2} - ' reports/final/DFIR-technical-report.txt
tail -n 8 reports/final/DFIR-technical-report.txt
less reports/final/DFIR-technical-report.txt
chmod 600 reports/final/*.txt
sha256sum scripts/bontech-final-report.sh reports/final/executive-summary.txt reports/final/DFIR-technical-report.txt > evidence/final-report.sha256
sha256sum -c evidence/final-report.sha256
bash -n scripts/bontech-closure-audit.sh
chmod 700 scripts/bontech-closure-audit.sh
./scripts/bontech-closure-audit.sh | tee reports/final/closure-audit.txt
echo "${PIPESTATUS[@]}"
tail -n 8 reports/final/closure-audit.txt
```
Require 21 source documents, 22 numbered sections, more than 100 lines, zero source errors and 12/12 checks. These are structural criteria only. The historical reported 10-line count was later reported resolved but no actual final count was supplied. Record final line and manifest counts. After review, write incident-closure.txt with conditional lab disposition, open risks, evidence retention and reviewer approval.
```bash
printf '\nClosure review timestamp (host UTC): %s\n' "$(date -u '+%Y-%m-%dT%H:%M:%SZ')" >> reports/final/incident-closure.txt
chmod 600 reports/final/*.txt
sha256sum scripts/bontech-closure-audit.sh reports/final/closure-audit.txt reports/final/incident-closure.txt > evidence/incident-closure.sha256
sha256sum -c evidence/incident-closure.sha256
```
Do not rewrite a previously hashed report or manifest to mask discrepancies. Version new reports and retain prior records. No public disclosure of private raw evidence.
