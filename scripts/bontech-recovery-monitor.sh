#!/bin/bash
cd "${BONTECH_PROJECT:-$HOME/BonTech-Incident-Response}" || exit 2
mkdir -p recovery/monitoring || exit 2
LOG=recovery/monitoring/recovery-monitor.log
ALERTS=0
ERRORS=0
report(){
  printf '[%s] [%s] %s\n' "$(date -u '+%Y-%m-%dT%H:%M:%SZ')" "$1" "$2" | tee -a "$LOG"
  local status=("${PIPESTATUS[@]}")
  if (( status[0] || status[1] )); then ERRORS=$((ERRORS+1)); fi
}
pass(){ report PASS "$1"; }
alert(){ ALERTS=$((ALERTS+1)); report ALERT "$1"; }
error(){ ERRORS=$((ERRORS+1)); report ERROR "$1"; }
report INFO 'BT-IR-001 monitoring started'
if PORTS=$(ss -H -ltn); then
  if awk '$4 ~ /:4444$/ {found=1} END{exit !found}' <<< "$PORTS"; then
    alert 'BT-R001: Suspicious port 4444 listening'
  else pass 'BT-R001: Port 4444 not listening'; fi
  if awk '$4 ~ /:22$/ {found=1} END{exit !found}' <<< "$PORTS"; then
    pass 'BT-R002: SSH port 22 listening'
  else alert 'BT-R002: SSH port 22 unavailable'; fi
else error 'Network listener collection failed'; fi
if sha256sum -c --status backups/app-integrity.sha256; then pass 'BT-R003: Application integrity verified'
else alert 'BT-R003: Application integrity check failed'; fi
getent passwd bontech-ir-test >/dev/null
case $? in
 0) alert 'BT-R004: Removed identity has reappeared';;
 2) pass 'BT-R004: Removed identity remains absent';;
 *) error 'BT-R004: Identity lookup failed';;
esac
if systemctl is-active --quiet systemd-journald; then pass 'BT-R005: Journal service active'
else alert 'BT-R005: Journal service check failed'; fi
if sha256sum -c --status baseline/integrity.sha256; then pass 'BT-R006: Baseline integrity verified'
else alert 'BT-R006: Baseline integrity check failed'; fi
report SUMMARY "Alerts: $ALERTS | Errors: $ERRORS"
report INFO 'Monitoring completed'
if (( ERRORS )); then exit 2; elif (( ALERTS )); then exit 1; else exit 0; fi
