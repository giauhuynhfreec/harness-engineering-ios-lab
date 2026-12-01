#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

generator="${NOTES_LAB_XCODEGEN:-xcodegen}"
swift_tool="${NOTES_LAB_SWIFT:-swift}"

for tool in "$generator" "$swift_tool"; do
  if ! command -v "$tool" >/dev/null 2>&1; then
    printf '[preflight] BLOCKED: thiếu tool %s\n' "$tool" >&2
    exit 127
  fi
done
printf '%s\n' '[preflight] 1/2 Sinh project'
if ! "$generator" generate; then
  printf '%s\n' '[preflight] BLOCKED: XcodeGen thất bại' >&2
  exit 1
fi
printf '%s\n' '[preflight] 2/2 Kiểm package baseline'
if ! CLANG_MODULE_CACHE_PATH="$PWD/.build/clang-cache" "$swift_tool" test \
  --package-path NotesCore --disable-sandbox --cache-path "$PWD/.build/swift-cache"; then
  printf '%s\n' '[preflight] BLOCKED: package baseline thất bại' >&2
  exit 1
fi
printf '%s\n' '[preflight] READY: package baseline đã kiểm'
