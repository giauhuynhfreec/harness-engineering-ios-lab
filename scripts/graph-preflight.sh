#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
mode="${1:?Cách dùng: graph-preflight.sh <normal|stuck|blocked>}"
case "$mode" in
    normal|stuck) reference=LoopFixtures/expected.json ;;
    blocked) reference=LoopFixtures/unavailable.json ;;
    *) printf '%s\n' INVALID_MODE; exit 2 ;;
esac
if ! command -v jq >/dev/null 2>&1; then
    printf '%s\n' MISSING_JQ
    exit 2
fi
if ! test -s "$reference"; then
    printf '%s\n' MISSING_REFERENCE
    exit 2
fi
if ! jq -es 'length == 1 and (.[0] | type == "object" and length > 0)' "$reference" >/dev/null; then
    printf '%s\n' INVALID_REFERENCE
    exit 2
fi
printf '%s\n' READY
