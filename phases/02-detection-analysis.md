# Phase 2 — Detection and analysis
## Synthetic authentication dataset
Run the reconstructed generator from the project directory (copy scripts from this repository into the lab scripts folder). It creates 2,000 synthetic events with the same aggregate counts and suspicious window as the original exercise, not the original bytes.
```bash
bash scripts/generate-logs.sh
wc -l logs/auth-sim.log
head -n 35 logs/auth-sim.log
tail -n 45 logs/auth-sim.log
less logs/auth-sim.log
grep -c 'Failed password' logs/auth-sim.log
grep -c 'Accepted ' logs/auth-sim.log
grep -c 'Accepted publickey' logs/auth-sim.log
grep -c 'Accepted password' logs/auth-sim.log
cp -a logs/auth-sim.log evidence/auth-original.log
sha256sum evidence/auth-original.log > evidence/auth-original.sha256
chmod 400 evidence/auth-original.log evidence/auth-original.sha256
sha256sum -c evidence/auth-original.sha256
```
## Triage and correlation
```bash
grep 'Failed password' logs/auth-sim.log | awk '{print $9}' | sort | uniq -c | sort -nr | tee evidence/failed-auth-by-ip.txt
awk '$9=="203.0.113.45"' logs/auth-sim.log | tee evidence/suspicious-ip-events.txt
wc -l evidence/suspicious-ip-events.txt
head -n 1 evidence/suspicious-ip-events.txt
tail -n 1 evidence/suspicious-ip-events.txt
grep -c 'Failed password' evidence/suspicious-ip-events.txt
grep 'Accepted password' evidence/suspicious-ip-events.txt
sha256sum evidence/suspicious-ip-events.txt > evidence/suspicious-ip-events.sha256
sha256sum -c evidence/suspicious-ip-events.sha256
```
Original results: 198 failures, 1802 successes (1801 public key, one password); 35 failures and one success from the documentation-only IP 203.0.113.45, targeting bontechadmin. First 12:04:30 UTC and last 12:22:00 UTC on Dec 5, 2026; 17m30s. This is suspicious in the scenario, not evidence of actual unauthorized access. Validate the login with the owner through a trusted channel, then correlate session and process telemetry. The fictional owner denial was part of the exercise.
## Account privileges
```bash
{ id bontechadmin; groups bontechadmin; sudo -l -U bontechadmin; getent passwd bontechadmin; } > evidence/account-privileges.txt
cat evidence/account-privileges.txt
```
Sudo authorization increases potential impact but does not prove root execution.
## Harmless network and process simulation
```bash
mkdir -p simulation/service
nohup python3 -m http.server 4444 --bind 127.0.0.1 --directory simulation/service > simulation/service-restart.log 2>&1 < /dev/null &
echo $! > simulation/process.pid
sudo ss -tulnp > evidence/current-listening-ports.txt
diff -u baseline/listening-ports.txt evidence/current-listening-ports.txt
sudo ss -ltnp 'sport = :4444' | tee evidence/suspicious-port.txt
PID=$(cat simulation/process.pid)
ps -ww -p "$PID" -o user:20,pid,ppid,stat,lstart,args
pstree -sp "$PID"
sudo ls -l /proc/"$PID"/exe /proc/"$PID"/cwd /proc/"$PID"/fd
sudo ss -antp | grep -F "pid=$PID,"
```
Reinitialize PID after reconnecting. Verify command and socket identity; a PID can be reused. Original process disappeared after a disconnect, then a replacement survived with PID 39285, PPID 1 and a loopback listener. PPID 1 does not prove malicious persistence. The service is benign and not a reverse shell.
```bash
{
echo 'Incident ID: BT-IR-001'
date -u
ps -ww -p "$PID" -o user:20,pid,ppid,stat,lstart,args
pstree -sp "$PID"
sudo ls -l /proc/"$PID"/exe /proc/"$PID"/cwd /proc/"$PID"/fd
sudo ss -ltnp 'sport = :4444'
} > evidence/suspicious-process.txt 2>&1
sha256sum evidence/suspicious-process.txt > evidence/suspicious-process.sha256
sha256sum -c evidence/suspicious-process.sha256
```
## Mock configuration integrity
```bash
mkdir -p simulation/application
cat > simulation/application/app.conf <<'EOF'
application_name=BonTech
environment=production
debug=false
authentication=enabled
logging=enabled
access_level=restricted
EOF
cp -a simulation/application/app.conf backups/app-original.conf
sha256sum simulation/application/app.conf > backups/app-integrity.sha256
sha256sum -c backups/app-integrity.sha256
chmod 400 backups/app-original.conf backups/app-integrity.sha256
# Modify ONLY this inert mock file
sed -i 's/debug=false/debug=true/; s/logging=enabled/logging=disabled/; s/access_level=restricted/access_level=unrestricted/' simulation/application/app.conf
sha256sum -c backups/app-integrity.sha256
stat simulation/application/app.conf
diff -u backups/app-original.conf simulation/application/app.conf
find simulation/application -type f -mmin -60
{
date -u
stat simulation/application/app.conf
cat backups/app-integrity.sha256
sha256sum simulation/application/app.conf
diff -u backups/app-original.conf simulation/application/app.conf
} > evidence/file-integrity-investigation.txt 2>&1
cp -a simulation/application/app.conf evidence/app-modified.conf
sha256sum evidence/file-integrity-investigation.txt evidence/app-modified.conf > evidence/file-integrity.sha256
sha256sum -c evidence/file-integrity.sha256
```
Expected mismatch against original, then successful hash verification of the preserved modified copy. Three values changed, not four. A report hash of OK does not mean the investigated configuration was healthy.
## Persistence review (read only)
```bash
{
date -u
echo '=== User Scheduled Tasks ==='
crontab -l
echo '=== Root Scheduled Tasks ==='
sudo crontab -l
cat /etc/crontab
ls -la /etc/cron.d/ /etc/cron.daily/
systemctl list-timers --all --no-pager
systemctl list-unit-files --type=service --state=enabled --no-pager
echo '=== SSH Directory ==='
ls -la ~/.ssh/
ls -la /etc/systemd/system/
} > evidence/persistence-investigation.txt 2>&1
less evidence/persistence-investigation.txt
grep -inE 'error|failed|cannot|denied|not found' evidence/persistence-investigation.txt
sha256sum evidence/persistence-investigation.txt > evidence/persistence-investigation.sha256
sha256sum -c evidence/persistence-investigation.sha256
```
The screenshot showed an empty authorized_keys file and ordinary enabled service names, but the review was incomplete. Absence of grep matches does not prove absence of persistence. Scenario severity high, pending verification; no real attack demonstrated.
