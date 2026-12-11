#!/bin/bash
# Reconstructed deterministic dataset; not byte-identical to original.
set -euo pipefail
cd "${BONTECH_PROJECT:-$HOME/BonTech-Incident-Response}"
mkdir -p logs
if [[ -e logs/auth-sim.log ]]; then echo 'Refusing to overwrite existing dataset' >&2; exit 1; fi
export TZ=UTC
awk 'BEGIN {
  for(i=1;i<=2000;i++){
    ts=strftime("%Y-%m-%dT%H:%M:%SZ",1796428800+(i-1)*30)
    ip="192.168.50." (2+(i%19))
    result="Accepted publickey"
    if(i<=163) result="Failed password"
    if(i>=1450 && i<=1485){
      ip="203.0.113.45"
      result=(i==1485?"Accepted password":"Failed password")
    }
    printf "%s bontech-lab sshd[%d]: %s for bontechadmin from %s port 50222 ssh2\n",ts,2000+i,result,ip
  }
}' > logs/auth-sim.log
wc -l logs/auth-sim.log
