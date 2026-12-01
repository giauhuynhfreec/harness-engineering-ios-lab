#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

sim_id="${1:?Cách dùng: ./verify.sh <Simulator UUID>}"
result_dir="$(mktemp -d "/tmp/noteslab-verify.XXXXXX")"
printf '[verify] Result bundle: %s/NotesLab.xcresult\n' "$result_dir"

printf '%s\n' '[verify] 1/3 Generate và kiểm package'
./init.sh
printf '%s\n' '[verify] 2/3 SwiftLint'
swiftlint lint --strict --config .swiftlint.yml
printf '%s\n' '[verify] 3/3 Build và chạy XCUITest'
xcodebuild -project NotesLab.xcodeproj -scheme NotesLab \
  -destination "platform=iOS Simulator,id=$sim_id" \
  -destination-timeout 20 -derivedDataPath .build-ios -parallel-testing-enabled NO \
  -resultBundlePath "$result_dir/NotesLab.xcresult" test
printf '%s\n' '[verify] READY: package, lint và XCUITest đã kiểm'
