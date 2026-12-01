#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
./init.sh
xcodebuild -project NotesLab.xcodeproj -scheme NotesLab \
  -destination 'platform=iOS Simulator,name=Notes Lab Device,OS=26.4' \
  -destination-timeout 1 -derivedDataPath .build-ios build
