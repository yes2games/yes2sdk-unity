#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
log=$(mktemp "${TMPDIR:-/tmp}/checks.XXXXXX")
trap 'rm -f "$log"' EXIT

step() {
  local name=$1 began=$SECONDS rc=0
  shift
  "$@" >"$log" 2>&1 </dev/null || rc=$?
  if [ "$rc" -eq 0 ]; then
    grep '^Warning: ' "$log" || true
    echo "ok    $((SECONDS - began))s  $name"
    return 0
  fi
  cat "$log"
  echo "FAIL  $((SECONDS - began))s  $name: $*"
  [ "$rc" -ne 127 ] || exit 2
  exit 1
}

if ! command -v node >/dev/null; then
  echo "checks: node is missing" >&2
  exit 2
fi

step workflow-governance node 'ci~/verify-workflow-governance.mjs'
step release-state node 'ci~/verify-release-state.mjs'
step pre-push-hook node 'ci~/verify-pre-push-hook.mjs'
step core-contracts node 'ci~/verify-core-contracts.mjs'
step wrapper-parity node 'scripts~/check-wrapper-parity.mjs'
step jslib-bridges node 'scripts~/test-jslib-bridges.mjs'
step optimizer-anchors node 'scripts~/check-optimizer-anchors.mjs'
echo "passed in ${SECONDS}s"
