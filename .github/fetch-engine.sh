#!/usr/bin/env bash
# Borrows the private updater scripts for this run. GitHub signs a short-lived pass that proves which
# repository is asking, and the site only answers this one. No password is stored here.
set -euo pipefail
mkdir -p "$RUNNER_TEMP/engine"
for try in 1 2 3 4 5; do
  pass=$(curl -sf -H "Authorization: bearer $ACTIONS_ID_TOKEN_REQUEST_TOKEN" "$ACTIONS_ID_TOKEN_REQUEST_URL&audience=https://nogatekeep.vercel.app" | jq -r .value)
  echo "::add-mask::$pass"
  if curl -sf -m 60 -H "Authorization: Bearer $pass" https://nogatekeep.vercel.app/api/engine -o "$RUNNER_TEMP/engine.tgz" && tar xzf "$RUNNER_TEMP/engine.tgz" -C "$RUNNER_TEMP/engine"; then
    rm "$RUNNER_TEMP/engine.tgz"; echo "Ready"; exit 0
  fi
  echo "Try $try did not work"; sleep $((try * 10))
done
exit 1
