def nonempty_strings:
  type == "array" and length > 0
  and all(.[]; type == "string" and test("\\S"));

.features as $features
| if ($features | type != "array" or length == 0) then
    error("feature_list: thiếu danh sách feature")
  else
    [
      $features[]
      | if (.status | IN("not_started", "in_progress", "blocked", "passing") | not) then
          "\(.id): status không hợp lệ"
        elif (.verification | nonempty_strings | not) then
          "\(.id): thiếu verification"
        elif .status == "passing" and (.evidence | nonempty_strings | not) then
          "\(.id): passing thiếu evidence"
        else empty end
    ] as $issues
    | if ($issues | length) > 0 then error($issues | join("; "))
      elif ([$features[] | select(.status == "in_progress")] | length) > 1 then
        error("feature_list: chỉ được có một mục in_progress")
      else "FEATURE LIST OK" end
  end
