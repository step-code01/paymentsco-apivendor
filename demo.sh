#!/usr/bin/env bash
set -euo pipefail

SPEC_URL="https://api.github.com/repos/step-code01/paymentsco-apivendor/contents/openapi.yaml"

verify_live_version() {
  local target_ver="$1"
  echo "Verifying $SPEC_URL serves v${target_ver}..."
  for i in $(seq 1 10); do
    if curl -fsSL --max-time 5 -H "Accept: application/vnd.github.raw+json" -H "Cache-Control: no-cache" "$SPEC_URL" | grep -q "version: \"${target_ver}\""; then
      echo "READY: $SPEC_URL is now serving v${target_ver}"
      return 0
    fi
    sleep 1
  done
  echo "Note: check $SPEC_URL in a moment."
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
    verify_live_version "2.0.0"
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
    verify_live_version "1.0.0"
    ;;
  status)
    grep -m1 "version:" openapi.yaml || true
    echo "Spec URL: $SPEC_URL"
    ;;
  *)
    echo "Usage: $0 {break|reset|status}" >&2
    exit 1
    ;;
esac
