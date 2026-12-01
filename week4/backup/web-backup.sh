#!/usr/bin/env bash
set -o pipefail
umask 077
A_HOST=192.168.1.154
DEST=/srv/backups/web
LOG=/var/log/web-backup.log
TS=$(date +%Y%m%d-%H%M%S)
FILE="$DEST/html-$TS.tar.gz"

if ssh -i /root/.ssh/sync_ed25519 -o BatchMode=yes ubuntu@"$A_HOST" "tar -czf - -C /var/www html" > "$FILE" \
   && tar -tzf "$FILE" > /dev/null; then
    echo "$TS OK" >> "$LOG"
else
    echo "$TS FAILED" >> "$LOG"
    rm -f "$FILE"
fi
find "$DEST" -name 'html-*.tar.gz' -mtime +7 -delete
