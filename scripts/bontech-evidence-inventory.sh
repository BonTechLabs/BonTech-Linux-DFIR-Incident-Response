#!/bin/bash
cd "${BONTECH_PROJECT:-$HOME/BonTech-Incident-Response}" || exit 2
export TZ=UTC
set -o pipefail
COUNT=0; ERRORS=0
tmp=$(mktemp) || exit 2
trap 'rm -f "$tmp"' EXIT
# Use sudo for enumeration to avoid silently omitting restricted directories.
if ! sudo find evidence quarantine baseline recovery/current-state -type f -print0 | sort -z > "$tmp"; then
 echo 'ERROR: enumeration failed' >&2; exit 2
fi
echo 'BONTECH FORENSIC EVIDENCE INVENTORY — BT-IR-001'
date -u
echo "Operator: $(whoami)"
echo "Hostname: $(hostname)"
while IFS= read -r -d '' FILE; do
 COUNT=$((COUNT+1))
 printf 'Evidence ID: BT-INV-%03d\nFile path: %s\n' "$COUNT" "$FILE"
 sudo stat --printf='Owner: %U\nGroup: %G\nPermissions: %a\nSize: %s bytes\nModified: %y\n' "$FILE" || ERRORS=$((ERRORS+1))
 if HASH=$(sudo sha256sum -- "$FILE"); then
   echo "SHA-256: ${HASH%% *}"
 else ERRORS=$((ERRORS+1)); echo 'ERROR: hash failed'; fi
 echo '----------------------------------------'
done < "$tmp"
echo "Total files inventoried: $COUNT"
echo "Collection errors: $ERRORS"
echo "Inventory completed: $(date -u)"
(( COUNT>0 && ERRORS==0 ))
