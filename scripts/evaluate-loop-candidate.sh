#!/usr/bin/env bash
set -euo pipefail
candidate="${1:?Cách dùng: evaluate-loop-candidate.sh <candidate.json>}"
fixture="$(dirname "$0")/../LoopFixtures/expected.json"
jq -ern --slurpfile expected "$fixture" --slurpfile candidate "$candidate" '
  if ($expected | length) != 1 or ($expected[0] | type) != "object"
     or ($candidate | length) != 1 or ($candidate[0] | type) != "object" then
    error("cần đúng một JSON object trong mỗi file")
  else
    $expected[0] as $reference
    | $candidate[0] as $actual
    | if ($actual | keys) != ($reference | keys) then
        error("candidate thiếu hoặc thừa case")
      else
        [($reference | keys[]) as $case | select($actual[$case] != $reference[$case]) | $case] as $failed
        | if ($failed | length) == 0 then "PASS"
          else "RETRY " + ($failed | join(","))
          end
      end
  end
'
