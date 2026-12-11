# Phase 1 — Preparation
Objective: record normal host behavior before introducing any simulated anomaly. Use a disposable Ubuntu VM with console access, Windows PowerShell and SSH. Keep the raw outputs private.

## Workspace
```bash
mkdir -p ~/BonTech-Incident-Response
cd ~/BonTech-Incident-Response
mkdir -p baseline logs evidence quarantine backups scripts reports screenshots simulation
chmod 700 .
```
## Baseline collection
The following reconstructs the collection workflow; original command flags may differ. Compare like-for-like in recovery.
```bash
{ hostname; uname -a; cat /etc/os-release; } > baseline/system-info.txt
ip addr show > baseline/network-interfaces.txt
ip route show > baseline/routing-table.txt
sudo ss -tulnp > baseline/listening-ports.txt
sudo ss -tunap > baseline/network-connections.txt
ps aux > baseline/processes.txt
systemctl list-units --type=service --state=running --no-pager > baseline/services.txt
who > baseline/logged-in-users.txt
sudo journalctl -u systemd-logind --no-pager > baseline/login-history.txt
sudo journalctl -u ssh.service --no-pager > baseline/ssh-history.txt
timedatectl status > baseline/time-config.txt
ls -lh baseline
wc -l baseline/*.txt
```
The journal was used because last was unavailable. The baseline observed SSH TCP 22 (not 23), local DNS TCP/UDP 53 and Chrony UDP 323. The clock was unsynchronized and no IPv4 default route was observed; do not treat UTC display as proof of synchronization.

## Integrity and backup
```bash
sha256sum baseline/*.txt > baseline/integrity.sha256
sha256sum -c baseline/integrity.sha256
cp -a baseline backups/baseline-original
sed 's|  baseline/|  backups/baseline-original/|' baseline/integrity.sha256 | sha256sum -c -
chmod 400 baseline/*.txt baseline/integrity.sha256
chmod 400 backups/baseline-original/*
chmod 500 baseline backups/baseline-original
```
Acceptance: 11 recorded files pass verification. A manifest records file paths and hashes, not file contents. Local permissions do not make evidence immutable; a privileged operator can still alter it. Preserve a protected independent copy in real investigations.
