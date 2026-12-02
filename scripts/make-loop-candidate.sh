#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
mode="${1:?Cách dùng: make-loop-candidate.sh <normal|stuck> <feedback>}"
feedback="${2:?Cần feedback hoặc start}"

case "$mode:$feedback" in
    normal:start|stuck:start|stuck:title_only) variant=body_search ;;
    normal:title_only) variant=duplicate_title ;;
    normal:title_and_body) variant=body_priority ;;
    *) printf 'BLOCKED: maker không xử lý được %s / %s\n' "$mode" "$feedback" >&2; exit 2 ;;
esac

jq -e --arg key "$variant" '.[$key]' LoopFixtures/candidates.json
