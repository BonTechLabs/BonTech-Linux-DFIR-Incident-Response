#!/bin/bash
cd "${BONTECH_PROJECT:-$HOME/BonTech-Incident-Response}" || exit 2
PASSED=0; FAILED=0
check(){
 if [[ "$1" -eq 0 ]]; then echo "[PASS] $2"; PASSED=$((PASSED+1))
 else echo "[FAIL] $2"; FAILED=$((FAILED+1)); fi
}
echo 'BONTECH FINAL INCIDENT CLOSURE AUDIT — BT-IR-001'
date -u
./scripts/bontech-recovery-monitor.sh
check $? 'Post-recovery monitoring'
sha256sum -c --status baseline/integrity.sha256
check $? 'Original baseline integrity'
sha256sum -c --status backups/app-integrity.sha256
check $? 'Recovered configuration integrity'
sha256sum -c --status evidence/quarantine-integrity.sha256
check $? 'Quarantine integrity'
REPORT=reports/final/DFIR-technical-report.txt
if [[ -s "$REPORT" ]]; then
 LINES=$(wc -l < "$REPORT")
 SOURCES=$(grep -c '^Source document:' "$REPORT")
 SECTIONS=$(grep -Ec '^[0-9]{2} - ' "$REPORT")
 echo "Technical report lines: $LINES"
 echo "Source documents included: $SOURCES"
 echo "Numbered sections: $SECTIONS"
 [[ "$LINES" -gt 100 && "$SOURCES" -eq 21 && "$SECTIONS" -eq 22 ]] &&
 grep -qx 'Source document errors: 0' "$REPORT" &&
 grep -qx 'Report generation: SUCCESS' "$REPORT"
 check $? 'Technical report structural validation'
else check 1 'Technical report missing'; fi
for f in reports/final/executive-summary.txt reports/final/DFIR-technical-report.txt reports/residual-risks.txt reports/evidence-management/chain-of-custody.txt reports/security-hardening/corrective-actions.csv reports/lessons-learned/lessons-learned.txt; do
 test -s "$f"
 check $? "$f available"
done
MANIFESTS=0; HASH_ERRORS=0
for m in evidence/*.sha256; do
 [[ -f "$m" ]] || continue
 MANIFESTS=$((MANIFESTS+1))
 sudo sha256sum -c "$m" || HASH_ERRORS=$((HASH_ERRORS+1))
done
echo "Manifests checked: $MANIFESTS"
echo "Failed manifests: $HASH_ERRORS"
(( MANIFESTS>0 && HASH_ERRORS==0 ))
check $? 'Existing evidence manifests'
echo "Passed checks: $PASSED"
echo "Failed checks: $FAILED"
if (( FAILED==0 )); then
 echo 'TECHNICAL CLOSURE AUDIT: PASS'
 echo 'CASE STATUS: Pending final closure review'
 exit 0
else echo 'TECHNICAL CLOSURE AUDIT: FAIL'; echo 'CASE STATUS: OPEN'; exit 1; fi
