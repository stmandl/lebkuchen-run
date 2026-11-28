#!/bin/sh
# Upload Lebkuchen Run to the Hetzner webhosting over encrypted FTP (FTPS).
# Server and user come from .deploy.env (not committed); the password from the macOS Keychain.
set -eu
cd "$(dirname "$0")"
. ./.deploy.env   # sets HOST, FTPUSER, DIR
PW=$(security find-internet-password -s "$HOST" -a "$FTPUSER" -w)
ESC=$(printf '%s' "$PW" | sed 's/\\/\\\\/g; s/"/\\"/g')
for f in index.html fonts/*; do
  printf 'user = "%s:%s"\n' "$FTPUSER" "$ESC" |
    curl -sS -K - --ssl-reqd --ftp-create-dirs -T "$f" "ftp://$HOST/$DIR/$f"
  echo "uploaded $f"
done
echo "done: https://lebkuchen-run.mandlwerk.de/"
