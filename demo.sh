#!/usr/bin/env bash
set -euo pipefail

RAW_URL="https://raw.githubusercontent.com/step-code01/paymentsco-apivendor/main/openapi.yaml"

wait_for_version() {
  local target_ver="$1"
  echo "Waiting for raw.githubusercontent.com to serve v${target_ver}..."
  for i in $(seq 1 24); do
    if curl -fsSL --max-time 5 -H "Cache-Control: no-cache" "$RAW_URL" | grep -q "version: \"${target_ver}\""; then
      echo "READY: $RAW_URL is now serving v${target_ver}"
      return 0
    fi
    sleep 5
  done
  echo "Note: GitHub raw CDN may still be propagating v${target_ver}; check $RAW_URL in a moment."
}

cmd="${1:-status}"

case "$cmd" in
  break)
    cp specs/v2.yaml openapi.yaml
    git add openapi.yaml
    if git diff --cached --quiet; then
      echo "openapi.yaml is already at v2.0.0"
    else
      git commit -m "release: v2.0.0 breaking & additive API changes"
      git push origin main
    fi
    wait_for_version "2.0.0"
    ;;
  reset)
    cp specs/v1.yaml openapi.yaml
    git add openapi.yaml
    if git diff --cached --quiet; then
      echo "openapi.yaml is already at v1.0.0"
    else
      git commit -m "reset: restore v1.0.0 baseline spec"
      git push origin main
    fi
    wait_for_version "1.0.0"
    ;;
  status)
    grep -m1 "version:" openapi.yaml || true
    echo "Spec URL: $RAW_URL"
    ;;
  *)
    echo "Usage: $0 {break|reset|status}" >&2
    exit 1
    ;;
esac
