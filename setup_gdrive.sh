#!/usr/bin/env bash
set -euo pipefail

CONF="${RCLONE_CONFIG:-./rclone.conf}"
REMOTE="${GDRIVE_REMOTE:-gdrive}"
mkdir -p "$(dirname "$CONF")"

case "${1:-}" in
  auth)
    echo ">>> Authorizing Google Drive remote '${REMOTE}:'..."
    echo ">>> On a headless VPS, copy the printed URL to a local browser, complete login, and paste the verification code."
    rclone --config "$CONF" config create "$REMOTE" drive scope=drive config_is_local=false
    chmod 600 "$CONF"
    echo ">>> Testing root listing:"
    rclone --config "$CONF" lsd "${REMOTE}:"
    ;;
  status)
    rclone --config "$CONF" listremotes || true
    ;;
  *)
    echo "Usage: bash $0 {auth|status}"
    exit 1
    ;;
esac
