#!/bin/sh
set -eu
umask 077
notice() {
  echo "[railway] $1" >&2
  mkdir -p /tmp/setup
  printf '<!doctype html><html lang="en"><title>FileGator setup</title><h1>FileGator setup</h1><p>%s</p><p>Correct this in Railway and redeploy.</p></html>' "$1" >/tmp/setup/index.html
  chown -R 65532:65532 /tmp/setup
  exec su-exec 65532:65532 httpd -f -p 8080 -h /tmp/setup
}
p=${ADMIN_PASSWORD:-}
[ "${#p}" -ge 16 ] && [ "${#p}" -le 72 ] && [ "$(printf '%s' "$p" | wc -l)" -eq 0 ] || notice 'Set ADMIN_PASSWORD to 16–72 bytes on one line.'
cd /data
mkdir -p private repository || notice 'Check the /data volume.'
chown 65532:65532 . private repository
if [ ! -s private/users.json ]; then
  [ ! -f private/config.json ] && [ ! -f private/users.json ] || notice 'Restore the missing users file from backup.'
  hash=$(printf '%s\n' "$p" | htpasswd -niBC 12 admin) || notice 'Could not set the first password.'
  jq --arg hash "${hash#admin:}" '.["1"].password=$hash' /seed.json > private/.seed
  chown 65532:65532 private/.seed
  mv private/.seed private/users.json
fi
unset ADMIN_PASSWORD p hash
exec su-exec 65532:65532 filegator -init -addr 0.0.0.0:8080 -config /data/private/config.json
