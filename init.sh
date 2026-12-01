#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
xcodegen generate
CLANG_MODULE_CACHE_PATH="$PWD/.build/clang-cache" swift test --package-path NotesCore --disable-sandbox --cache-path "$PWD/.build/swift-cache"
