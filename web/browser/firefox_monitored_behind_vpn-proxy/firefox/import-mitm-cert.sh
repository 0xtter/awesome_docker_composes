#!/bin/sh
set -e

CERT_PEM="/mitmproxy-certs/mitmproxy-ca-cert.pem"
CERT_CRT="/usr/local/share/ca-certificates/mitmproxy.crt"

if [ ! -f "$CERT_PEM" ]; then
  echo "[WARN] mitmproxy cert not found at $CERT_PEM, skipping import."
  exit 0
fi

echo "[INFO] Importing mitmproxy CA into system trust..."
cp "$CERT_PEM" "$CERT_CRT"
update-ca-certificates || true

echo "[INFO] Looking for Firefox profile..."
PROFILE_DIR="$(find /config -maxdepth 3 -type d -name "*.default*" | head -n1 || true)"

if [ -z "$PROFILE_DIR" ]; then
  echo "[WARN] Firefox profile not found yet. NSS import skipped for now."
  echo "[INFO] System trust is updated; restart container after profile is created if needed."
  exit 0
fi

echo "[INFO] Importing mitmproxy CA into Firefox NSS DB: $PROFILE_DIR"
certutil -D -n "mitmproxy" -d "sql:$PROFILE_DIR" >/dev/null 2>&1 || true
certutil -A -n "mitmproxy" -t "C,," -i "$CERT_PEM" -d "sql:$PROFILE_DIR"

echo "[INFO] Verifying import..."
certutil -L -d "sql:$PROFILE_DIR" | grep -i mitmproxy || true

echo "[INFO] Done."
