# Phase 3 — Containment
Objective: restrict simulated activity without harming legitimate administrative access. Preserve before changing. The original containment report was inaccurate; Phase 4 shows corrective validation.
## Process containment
```bash
cd ~/BonTech-Incident-Response
PID=$(cat simulation/process.pid)
ps -ww -p "$PID" -o user:20,pid,ppid,stat,lstart,args
sudo ss -ltnp 'sport = :4444'
```
Only if the full command, owner and listener identify the disposable loopback Python service, immediately recheck then run:
```bash
kill -TERM "$PID"
sleep 3
ps -fp "$PID"
sudo ss -ltnp 'sport = :4444'
sudo ss -ltnp 'sport = :22'
```
Do not kill unrelated processes; if the service is absent, skip termination. No row for 4444 means no TCP listener at collection time, not a firewall rule.
## File quarantine
```bash
sha256sum -c evidence/file-integrity.sha256
cmp simulation/application/app.conf evidence/app-modified.conf
# Proceed only if both checks pass and destination is absent
mv -i simulation/application/app.conf quarantine/app-compromised.conf
chmod 400 quarantine/app-compromised.conf
sha256sum quarantine/app-compromised.conf > evidence/quarantine-integrity.sha256
sha256sum -c evidence/quarantine-integrity.sha256
ls -la simulation/application quarantine
```
## Identity containment
Only use the disposable account bontech-ir-test. Never lock bontechadmin. Confirm the test identity does not already belong to someone before creating it.
```bash
getent passwd bontech-ir-test
sudo adduser --disabled-password --gecos '' bontech-ir-test
{ date -u; id bontech-ir-test; sudo passwd -S bontech-ir-test; sudo chage -l bontech-ir-test; ps -u bontech-ir-test; } > evidence/pre-identity-containment.txt 2>&1
sudo passwd -l bontech-ir-test
sudo chage -E 1970-01-02 bontech-ir-test
sudo passwd -S bontech-ir-test
sudo chage -l bontech-ir-test
loginctl list-sessions
{ date -u; sudo passwd -S bontech-ir-test; sudo chage -l bontech-ir-test; } > evidence/identity-containment.txt 2>&1
sha256sum evidence/pre-identity-containment.txt evidence/identity-containment.txt > evidence/identity-containment.sha256
sha256sum -c evidence/identity-containment.sha256
```
Password locking alone is not session revocation or complete access restriction.
## Network containment (dry-run only)
```bash
sudo ufw status verbose
sudo nft list ruleset
sudo ufw --dry-run deny in 4444/tcp
sudo ufw --dry-run deny out to 203.0.113.45
sudo ss -ltnp 'sport = :22'
sudo ss -ltnp 'sport = :4444'
```
No real policy changes were applied. The source IP is reserved for documentation. Capture the above outputs privately and hash the capture. Do not enable, reset or reload firewall rules.
## Final validation
```bash
sha256sum -c baseline/integrity.sha256
for manifest in evidence/*.sha256; do sudo sha256sum -c "$manifest"; done
```
Stop and investigate failures. Validate SSH from a separate client in recovery.
