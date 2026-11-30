#!/usr/bin/env bash
set -euo pipefail

JSDELIVR_URL="https://cdn.jsdelivr.net/gh/step-code01/paymentsco-apivendor@main/openapi.yaml"
PURGE_URL="https://purge.jsdelivr.net/gh/step-code01/paymentsco-apivendor@main/openapi.yaml"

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
    echo "Purging jsDelivr cache..."
    curl -fsSL "$PURGE_URL" >/dev/null || true
    echo "Live spec updated to v2.0.0: $JSDELIVR_URL"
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
    echo "Purging jsDelivr cache..."
    curl -fsSL "$PURGE_URL" >/dev/null || true
    echo "Live spec restored to v1.0.0: $JSDELIVR_URL"
    ;;
  status)
    grep -m1 "version:" openapi.yaml || true
    echo "Spec URL: $JSDELIVR_URL"
    ;;
  *)
    echo "Usage: $0 {break|reset|status}" >&2
    exit 1
    ;;
esac
