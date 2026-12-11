# Phase 5 — Recovery
## Restore trusted mock configuration
```bash
cd ~/BonTech-Incident-Response
cat backups/app-original.conf
cat backups/app-integrity.sha256
sed 's|simulation/application/app.conf|backups/app-original.conf|' backups/app-integrity.sha256 | sha256sum -c -
sha256sum -c evidence/quarantine-integrity.sha256
```
Only proceed on success and absent destination.
```bash
{
date -u
ls -lh backups/app-original.conf
sed 's|simulation/application/app.conf|backups/app-original.conf|' backups/app-integrity.sha256 | sha256sum -c -
ls -la simulation/application
sha256sum -c evidence/quarantine-integrity.sha256
} > evidence/pre-recovery.txt 2>&1
sha256sum evidence/pre-recovery.txt > evidence/pre-recovery.sha256
sha256sum -c evidence/pre-recovery.sha256
mkdir -p simulation/application
cp -ai backups/app-original.conf simulation/application/app.conf
chmod 600 simulation/application/app.conf
{
date -u
cat simulation/application/app.conf
ls -l simulation/application/app.conf
sha256sum -c backups/app-integrity.sha256
diff -u backups/app-original.conf simulation/application/app.conf
sha256sum -c evidence/quarantine-integrity.sha256
} > evidence/application-recovery.txt 2>&1
cat evidence/application-recovery.txt
sha256sum evidence/application-recovery.txt > evidence/application-recovery.sha256
sha256sum -c evidence/application-recovery.sha256
```
The mock file has no live application attached. Integrity verifies bytes, not functional application security.
## Baseline comparison
```bash
sha256sum -c baseline/integrity.sha256
mkdir -p recovery/current-state
sudo ss -tulnp > recovery/current-state/listening-ports.txt
ps aux > recovery/current-state/processes.txt
systemctl list-units --type=service --state=running --no-pager > recovery/current-state/services.txt
ip addr show > recovery/current-state/network-interfaces.txt
ip route show > recovery/current-state/routing-table.txt
who > recovery/current-state/logged-in-users.txt
timedatectl status > recovery/current-state/time-config.txt
{
date -u
for f in recovery/current-state/*.txt; do
 name=$(basename "$f")
 echo "=== Comparing $name ==="
 diff -u "baseline/$name" "$f"
 case $? in 0) echo 'Result: No differences';; 1) echo 'Result: Differences detected - review required';; *) echo 'Result: Comparison error';; esac
done
} > evidence/recovery-baseline-comparison.txt 2>&1
less evidence/recovery-baseline-comparison.txt
grep -E '^=== Comparing|^Result:' evidence/recovery-baseline-comparison.txt
sha256sum recovery/current-state/*.txt > evidence/recovery-state.sha256
sha256sum evidence/recovery-baseline-comparison.txt > evidence/recovery-baseline-comparison.sha256
sha256sum -c evidence/recovery-state.sha256
sha256sum -c evidence/recovery-baseline-comparison.sha256
```
Diff code 1 means differences, not an execution failure. PIDs, times and resource use may change legitimately. Actual deviations were not independently supplied.
## Operational checks
```bash
{
date -u
systemctl status ssh.service ssh.socket --no-pager
sudo ss -ltnp 'sport = :22'
sudo ss -ltnp 'sport = :4444'
systemctl --failed --no-pager
systemctl is-active rsyslog
systemctl is-active systemd-journald
systemctl is-active fail2ban
sudo fail2ban-client status
sudo ufw status verbose
df -h
free -h
uptime
ps -eo user,pid,ppid,%cpu,%mem,args --sort=-%cpu | head -n 11
ps -eo user,pid,ppid,%cpu,%mem,args --sort=-%mem | head -n 11
sha256sum -c backups/app-integrity.sha256
sha256sum -c evidence/quarantine-integrity.sha256
getent passwd bontech-ir-test
timedatectl status
} > evidence/operational-validation.txt 2>&1
less evidence/operational-validation.txt
sha256sum evidence/operational-validation.txt > evidence/operational-validation.sha256
sha256sum -c evidence/operational-validation.sha256
```
From a new Windows PowerShell terminal, keep existing session open; substitute the VM IP:
```powershell
Test-NetConnection -ComputerName <VM-IP> -Port 22
Test-NetConnection -ComputerName <VM-IP> -Port 4444
ssh bontechadmin@<VM-IP>
```
Then in Ubuntu: whoami; hostname. A remote negative test on 4444 is insufficient since the service was loopback-only. Verify locally too.
## Monitoring and controlled test
```bash
mkdir -p recovery/monitoring
bash -n scripts/bontech-recovery-monitor.sh
chmod 700 scripts/bontech-recovery-monitor.sh
./scripts/bontech-recovery-monitor.sh
echo $?
grep -F '[PASS]' recovery/monitoring/recovery-monitor.log
grep -F '[ALERT]' recovery/monitoring/recovery-monitor.log
grep -F '[SUMMARY]' recovery/monitoring/recovery-monitor.log
sha256sum -c backups/app-integrity.sha256
# Only if baseline check succeeds; mock file only
echo '# BONTECH MONITORING TEST' >> simulation/application/app.conf
./scripts/bontech-recovery-monitor.sh
echo $?
# Restore from previously validated backup
cp backups/app-original.conf simulation/application/app.conf
chmod 600 simulation/application/app.conf
sha256sum -c backups/app-integrity.sha256
./scripts/bontech-recovery-monitor.sh
echo $?
cp recovery/monitoring/recovery-monitor.log evidence/recovery-monitor-test.txt
sha256sum scripts/bontech-recovery-monitor.sh evidence/recovery-monitor-test.txt > evidence/recovery-monitor.sha256
sha256sum -c evidence/recovery-monitor.sha256
```
Expected 0 alerts, 1 integrity alert, 0 alerts. Only the integrity rule was positively exercised in this controlled test. Monitoring is on demand; do not hash the changing live log.
## Acceptance
```bash
bash -n scripts/bontech-recovery-validation.sh
chmod 700 scripts/bontech-recovery-validation.sh
./scripts/bontech-recovery-validation.sh | tee reports/final-recovery-validation.txt
echo "${PIPESTATUS[@]}"
```
Create reports/residual-risks.txt using the case study risk register, then:
```bash
sha256sum scripts/bontech-recovery-validation.sh reports/final-recovery-validation.txt reports/residual-risks.txt > evidence/final-recovery.sha256
sha256sum -c evidence/final-recovery.sha256
```
Eight technical checks reported passed; conditional lab recovery only. Risk acceptance and production authorization are not implied.
