#!/bin/bash
cd "${BONTECH_PROJECT:-$HOME/BonTech-Incident-Response}" || exit 2
PASSED=0
FAILED=0
check(){
 if [[ "$1" -eq 0 ]]; then echo "[PASS] $2"; PASSED=$((PASSED+1))
 else echo "[FAIL] $2"; FAILED=$((FAILED+1)); fi
}
echo 'BONTECH RECOVERY ACCEPTANCE REPORT — BT-IR-001'
date -u
if PORTS=$(ss -H -ltn); then
 awk '$4 ~ /:4444$/ {found=1} END{exit found?1:0}' <<< "$PORTS"
 check $? 'RC-001 Suspicious port absent'
 awk '$4 ~ /:22$/ {found=1} END{exit !found}' <<< "$PORTS"
 check $? 'RC-002 SSH listener available'
else
 check 1 'RC-001 Listener collection failed'
 check 1 'RC-002 Listener collection failed'
fi
getent passwd bontech-ir-test >/dev/null
[[ $? -eq 2 ]]
check $? 'RC-003 Test identity absent'
sha256sum -c --status backups/app-integrity.sha256
check $? 'RC-004 Application integrity'
sha256sum -c --status baseline/integrity.sha256
check $? 'RC-005 Baseline integrity'
sha256sum -c --status evidence/quarantine-integrity.sha256
check $? 'RC-006 Quarantine integrity'
./scripts/bontech-recovery-monitor.sh
check $? 'RC-007 Monitoring'
count=0; errors=0
for m in evidence/*.sha256; do
 [[ -f "$m" ]] || continue
 count=$((count+1))
 sudo sha256sum -c "$m" || errors=$((errors+1))
done
(( count>0 && errors==0 ))
check $? 'RC-008 Evidence integrity'
echo "Passed checks: $PASSED"
echo "Failed checks: $FAILED"
echo "Manifests checked: $count"
if (( FAILED==0 )); then
 echo 'TECHNICAL RECOVERY VALIDATION: PASS'
 echo 'AUTHORIZATION: Pending risk review'
 exit 0
else
 echo 'TECHNICAL RECOVERY VALIDATION: FAIL'
 echo 'AUTHORIZATION: NOT APPROVED'
 exit 1
fi
