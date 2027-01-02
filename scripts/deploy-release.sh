#!/usr/bin/env bash
set -euo pipefail

scripts/check-release-version.sh
: "${DEVVIT_TOKEN:?DEVVIT_TOKEN secret is required}"
mkdir -p "$HOME/.devvit"
printf '%s' "$DEVVIT_TOKEN" > "$HOME/.devvit/token"
chmod 600 "$HOME/.devvit/token"

package_version="$(node -p "require('./package.json').version")"
npm run deploy -- --version "$package_version"
