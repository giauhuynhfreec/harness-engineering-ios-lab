#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

block() {
    printf 'BLOCKED: %s\n' "$1" >&2
    exit 2
}

mode="${1:-}"
budget="${2:-}"
case "$mode" in
    normal|stuck|blocked) ;;
    *) block INVALID_MODE ;;
esac
case "$budget" in
    1|2|3) ;;
    *) block INVALID_BUDGET ;;
esac
command -v jq >/dev/null 2>&1 || block MISSING_JQ

run_dir="$(mktemp -d /tmp/noteslab-graph.XXXXXX)" || block SCRATCH_ERROR
state="$run_dir/state.json"
revision="$(git rev-parse --short HEAD)" || block REVISION_ERROR
started="$(date -u '+%Y-%m-%dT%H:%M:%SZ')" || block CLOCK_ERROR
node=preflight
attempt=0
feedback=start
jq -n --arg mode "$mode" --argjson budget "$budget" \
    --arg revision "$revision" --arg started "$started" \
    '{node:"preflight", mode:$mode, budget:$budget, attempts:0, feedback:"start",
      revision:$revision, startedAt:$started, history:[]}' > "$state.next" && mv "$state.next" "$state" || block STATE_ERROR
printf 'state=%s\n' "$state" || block OUTPUT_ERROR

transition() {
    local next="$1" detail="$2"
    jq --arg next "$next" --arg detail "$detail" --arg feedback "$feedback" \
        --argjson attempt "$attempt" '
        .history += [{from:.node, to:$next, attempt:$attempt, detail:$detail}]
        | .node = $next | .attempts = $attempt | .feedback = $feedback
    ' "$state" > "$state.next" && mv "$state.next" "$state" || block STATE_ERROR
    node="$next"
}

while true; do
    case "$node" in
        preflight)
            if result="$(scripts/graph-preflight.sh "$mode")" && [[ "$result" == READY ]]; then
                transition implement "$result"
            else
                transition BLOCKED "${result:-PREFLIGHT_ERROR}"
            fi ;;
        implement)
            attempt=$((attempt + 1))
            candidate="$run_dir/candidate-$attempt.json"
            if scripts/make-loop-candidate.sh "$mode" "$feedback" > "$candidate"; then
                transition verify "candidate-$attempt.json"
            else
                transition BLOCKED MAKER_ERROR
            fi ;;
        verify)
            if ! verdict="$(scripts/evaluate-loop-candidate.sh "$candidate")"; then
                transition BLOCKED EVALUATOR_ERROR
            else
                case "$verdict" in
                    PASS) transition ACCEPT "$verdict" ;;
                    "RETRY "*)
                        feedback="${verdict#RETRY }"
                        if (( attempt < budget )); then
                            transition implement "$verdict"
                        else
                            transition STOP_BUDGET "$verdict"
                        fi ;;
                    *) transition BLOCKED INVALID_VERDICT ;;
                esac
            fi ;;
        ACCEPT) printf '%s\n' ACCEPT; exit 0 ;;
        STOP_BUDGET) printf '%s\n' STOP_BUDGET; exit 1 ;;
        BLOCKED) printf '%s\n' BLOCKED; exit 2 ;;
        *) block INVALID_NODE ;;
    esac
done
