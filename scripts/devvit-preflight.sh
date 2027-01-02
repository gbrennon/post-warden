#!/usr/bin/env bash
set -euo pipefail

: "${DEVVIT_TOKEN:?DEVVIT_TOKEN secret is required}"
mkdir -p "$HOME/.devvit"
printf '%s' "$DEVVIT_TOKEN" > "$HOME/.devvit/token"
chmod 600 "$HOME/.devvit/token"

npx --no-install devvit whoami
