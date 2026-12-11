# Phase 4 — Eradication
## Corrective process remediation
The original screenshot showed PID 39285 still in state S and listening on 127.0.0.1:4444. The actual cause of premature reporting was not established. Reproduction uses the current PID, not the historical number.
```bash
PID=$(cat simulation/process.pid)
ps -ww -p "$PID" -o user:20,pid,ppid,stat,lstart,args
sudo ss -ltnp 'sport = :4444'
{
date -u
ps -ww -p "$PID" -o user:20,pid,ppid,stat,lstart,args
sudo ss -ltnp 'sport = :4444'
} > evidence/corrective-containment.txt 2>&1
```
Only after verifying the identified lab process is still active and matches the full Python command, terminate it:
```bash
kill -TERM "$PID"
sleep 3
{
date -u
ps -fp "$PID"
sudo ss -ltnp 'sport = :4444'
sudo ss -ltnp 'sport = :22'
} | tee evidence/process-eradication.txt
sha256sum evidence/corrective-containment.txt evidence/process-eradication.txt > evidence/process-eradication.sha256
sha256sum -c evidence/process-eradication.sha256
```
Screenshot confirmed no PID row or 4444 listener, SSH IPv4/IPv6 listeners with sshd PID 1169 and systemd.
## Preserve residual artifacts
```bash
find simulation -type f -ls
mkdir -p evidence/residual-artifacts
# Copy existing files only; original session had two empty logs
for f in service.log service-restart.log process.pid; do
  if [ -f "simulation/$f" ]; then cp -a "simulation/$f" evidence/residual-artifacts/; fi
done
sha256sum evidence/residual-artifacts/* > evidence/residual-artifacts.sha256
sha256sum -c evidence/residual-artifacts.sha256
for f in evidence/residual-artifacts/*; do cmp "simulation/$(basename "$f")" "$f" || break; done
chmod 400 evidence/residual-artifacts/*
chmod 500 evidence/residual-artifacts
```
After all copies match and listener is absent, remove only the three named disposable files if present:
```bash
rm -i simulation/process.pid simulation/service.log simulation/service-restart.log
rmdir simulation/service
find simulation -type f
sha256sum -c evidence/residual-artifacts.sha256
```
## Identity eradication
```bash
id bontech-ir-test
sudo passwd -S bontech-ir-test
sudo chage -l bontech-ir-test
ps -u bontech-ir-test
loginctl list-sessions
sudo ls -lah /home/bontech-ir-test
sudo find / -xdev -user bontech-ir-test -ls
```
Record outputs and UID before removal. Investigate unexpected owned files or sessions. Only remove the account created specifically for this lab.
```bash
{
date -u
id bontech-ir-test
getent passwd bontech-ir-test
sudo passwd -S bontech-ir-test
sudo chage -l bontech-ir-test
ps -u bontech-ir-test
sudo find / -xdev -user bontech-ir-test -ls
} > evidence/pre-identity-eradication.txt 2>&1
sudo tar -czf evidence/test-account-home.tar.gz -C /home bontech-ir-test
sudo tar -tzf evidence/test-account-home.tar.gz
sudo chmod 400 evidence/test-account-home.tar.gz
sudo sha256sum evidence/pre-identity-eradication.txt evidence/test-account-home.tar.gz > evidence/pre-identity-eradication.sha256
sudo sha256sum -c evidence/pre-identity-eradication.sha256
```
After confirming evidence integrity, no active sessions/processes and authorized disposal:
```bash
sudo userdel -r bontech-ir-test
{
date -u
getent passwd bontech-ir-test
id bontech-ir-test
ls -ld /home/bontech-ir-test
id bontechadmin
sudo ss -ltnp 'sport = :22'
} > evidence/post-identity-eradication.txt 2>&1
# Search for the actual former UID recorded above (1001 in original lab)
sudo find / -xdev -uid 1001 -ls
sha256sum evidence/post-identity-eradication.txt > evidence/post-identity-eradication.sha256
sha256sum -c evidence/post-identity-eradication.sha256
```
Missing-account messages are expected. Do not delete remaining files automatically.
## Root cause/control assessment
```bash
{
date -u
sudo sshd -T | grep -E '^(passwordauthentication|pubkeyauthentication|permitrootlogin|authenticationmethods|maxauthtries|logingracetime|kbdinteractiveauthentication|usepam) '
sudo -l -U bontechadmin
systemctl status fail2ban --no-pager
sudo ufw status verbose
timedatectl status
systemctl is-active rsyslog
systemctl is-active systemd-journald
} > evidence/root-cause-investigation.txt 2>&1
cat evidence/root-cause-investigation.txt
sha256sum evidence/root-cause-investigation.txt > evidence/root-cause-investigation.sha256
sha256sum -c evidence/root-cause-investigation.sha256
```
Reported password authentication no, public key yes, root login yes, Fail2ban and firewall active, clock unsynchronized. These do not establish an actual root cause; synthetic password success is distinct from current SSH policy. No SSH changes.
## Final eradication validation
```bash
{
date -u
sudo ss -ltnp 'sport = :4444'
sudo ss -ltnp 'sport = :22'
getent passwd bontech-ir-test
find simulation -type f
ls -lah quarantine
sha256sum -c baseline/integrity.sha256
for m in evidence/*.sha256; do
 [ "$m" = evidence/final-eradication.sha256 ] || sudo sha256sum -c "$m"
done
} > evidence/final-eradication.txt 2>&1
cat evidence/final-eradication.txt
sha256sum evidence/final-eradication.txt > evidence/final-eradication.sha256
sha256sum -c evidence/final-eradication.sha256
```
Read actual results before recovery. Hashing a failed report does not make it pass.
