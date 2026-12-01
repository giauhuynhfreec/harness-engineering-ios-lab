#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
printf "%s\n" "[1/2] Kiểm package và sinh project"
./init.sh
printf "%s\n" "[2/2] Build NotesLab trên iPhone 17 Pro Max / iOS 26.4"
xcodebuild -project NotesLab.xcodeproj -scheme NotesLab \
  -destination 'platform=iOS Simulator,name=iPhone 17 Pro Max,OS=26.4' \
  -destination-timeout 10 -derivedDataPath .build-ios build
