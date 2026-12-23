#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."

if command -v shellcheck >/dev/null 2>&1; then
  shellcheck scripts/*.sh
fi

if command -v actionlint >/dev/null 2>&1 && [ -d .github/workflows ]; then
  actionlint .github/workflows/*.yml
fi

npm run check
npm test

if command -v swift >/dev/null 2>&1; then
  swift test
fi
