#!/usr/bin/env bash
# One-step start for God's Eye View in GitHub Codespaces.
export NVM_DIR="${NVM_DIR:-/usr/local/share/nvm}"
[ -s "$NVM_DIR/nvm.sh" ] && . "$NVM_DIR/nvm.sh"
nvm install 24
nvm use 24
echo "== Installing (takes a few minutes) =="
npm ci || { echo "!! Install failed - send Claude a screenshot of the lines above"; exit 1; }
npm run doctor
HOST="$CODESPACE_NAME-4173.$GITHUB_CODESPACES_PORT_FORWARDING_DOMAIN"
echo "== Starting. When it settles, open the PORTS tab and tap the globe next to 4173 =="
echo "== Or open: https://$HOST =="
GEV_ALLOWED_HOSTS="$HOST" npm run dev
