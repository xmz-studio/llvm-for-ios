#!/usr/bin/env bash
set -euo pipefail

curl -fsSL https://nodejs.org/dist/index.json -o /tmp/node-index.json
jq -r '
  [ .[]
    | select(.version | test("^v[0-9]+\\.[0-9]+\\.[0-9]+$"))
    | select(.files | index("osx-arm64-tar") or index("linux-x64") or true)
    | {version: (.version | ltrimstr("v")), date: .date}
  ]
  | sort_by(.date) | reverse
  | .[0:6]
  | map(.version)
' /tmp/node-index.json
