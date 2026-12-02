#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

run_dir="$(mktemp -d /tmp/noteslab-linear.XXXXXX)"
printf 'run_dir=%s\n' "$run_dir"
scripts/make-loop-candidate.sh normal start > "$run_dir/candidate-1.json"
verdict="$(scripts/evaluate-loop-candidate.sh "$run_dir/candidate-1.json")"
printf '%s\n' "$verdict"
test "$verdict" = PASS
