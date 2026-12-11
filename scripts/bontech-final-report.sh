#!/bin/bash
cd "${BONTECH_PROJECT:-$HOME/BonTech-Incident-Response}" || exit 2
ERRORS=0
section(){ printf '\n========================================\n%s\n========================================\n' "$1"; }
include_file(){
 echo "Source document: $1"
 if [[ -s "$1" && -r "$1" ]]; then cat "$1" || ERRORS=$((ERRORS+1)); echo
 else echo "ERROR: Missing, empty or unreadable $1"; ERRORS=$((ERRORS+1)); fi
}
section 'BONTECH DIGITAL FORENSICS AND INCIDENT RESPONSE'
echo 'Incident ID: BT-IR-001'
date -u
echo "Operator: $(whoami)"
echo "Hostname: $(hostname)"
section '01 - EXECUTIVE SUMMARY'
include_file reports/final/executive-summary.txt
section '02 - INCIDENT STATISTICS'
include_file reports/impact-assessment/incident-statistics.txt
section '03 - FORENSIC INCIDENT TIMELINE'
include_file reports/timeline/incident-timeline-summary.txt
section '04 - ACCOUNT PRIVILEGE INVESTIGATION'
include_file evidence/account-privileges.txt
section '05 - PROCESS INVESTIGATION'
include_file evidence/suspicious-process.txt
section '06 - FILE INTEGRITY INVESTIGATION'
include_file evidence/file-integrity-investigation.txt
section '07 - PERSISTENCE INVESTIGATION'
include_file evidence/persistence-investigation.txt
section '08 - CORRECTIVE CONTAINMENT'
include_file evidence/corrective-containment.txt
section '09 - PROCESS ERADICATION'
include_file evidence/process-eradication.txt
section '10 - IDENTITY ERADICATION'
include_file evidence/post-identity-eradication.txt
section '11 - ROOT CAUSE SECURITY ASSESSMENT'
include_file evidence/root-cause-investigation.txt
section '12 - FINAL ERADICATION VALIDATION'
include_file evidence/final-eradication.txt
section '13 - APPLICATION RECOVERY'
include_file evidence/application-recovery.txt
section '14 - FINAL RECOVERY VALIDATION'
include_file reports/final-recovery-validation.txt
section '15 - RESIDUAL SECURITY RISKS'
include_file reports/residual-risks.txt
section '16 - CHAIN OF CUSTODY'
include_file reports/evidence-management/chain-of-custody.txt
section '17 - BUSINESS IMPACT ASSESSMENT'
include_file reports/impact-assessment/business-impact.txt
section '18 - RESPONSE EFFECTIVENESS'
include_file reports/response-effectiveness/response-assessment.txt
section '19 - LESSONS LEARNED'
include_file reports/lessons-learned/lessons-learned.txt
section '20 - CORRECTIVE ACTION REGISTER'
include_file reports/security-hardening/corrective-actions.csv
section '21 - SECURITY HARDENING ROADMAP'
include_file reports/security-hardening/hardening-roadmap.txt
section '22 - INVESTIGATION LIMITATIONS'
echo 'Synthetic events; no demonstrated causal relationship or production compromise.'
echo 'Clock synchronization unresolved; local evidence; incomplete persistence review; dry-run firewall restrictions.'
section 'REPORT GENERATION SUMMARY'
echo "Source document errors: $ERRORS"
if (( ERRORS==0 )); then echo 'Report generation: SUCCESS'; exit 0
else echo 'Report generation: INCOMPLETE'; exit 1; fi
