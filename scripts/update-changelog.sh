#!/usr/bin/env bash
set -euo pipefail

readonly CHANGELOG_FILE='CHANGELOG.md'
readonly CONFIG_FILE='cliff.toml'
readonly TARGET_BRANCH="${TARGET_BRANCH:?TARGET_BRANCH is required}"
readonly VERSION="${VERSION:-}"
readonly GIT_USER_NAME="${GIT_USER_NAME:-forgejo-actions[bot]}"
readonly GIT_USER_EMAIL="${GIT_USER_EMAIL:-forgejo-actions[bot]@codeberg.org}"

temporary_file="$(mktemp)"
unreleased_file=""
existing_file=""
trap 'rm -f -- "$temporary_file" "$unreleased_file" "$existing_file"' EXIT

git fetch --quiet --tags origin "$TARGET_BRANCH:refs/remotes/origin/$TARGET_BRANCH"
git reset --hard --quiet "origin/$TARGET_BRANCH"

if [[ -n "$VERSION" ]]; then
  git cliff --config "$CONFIG_FILE" --tag "$VERSION" --no-exec \
    --output "$temporary_file"
else
  unreleased_file="$(mktemp)"
  existing_file="$(mktemp)"
  trap - EXIT
  trap 'rm -f -- "$temporary_file" "$unreleased_file" "$existing_file"' EXIT

  git cliff --config "$CONFIG_FILE" --unreleased --strip header \
    --output "$unreleased_file"
  if [[ -f "$CHANGELOG_FILE" ]]; then
    awk '
      /^## \[Unreleased\]/ { skipping = 1; next }
      skipping && /^## \[/ { skipping = 0 }
      /^\\$/ { next }
      /^# Changelog$/ { next }
      !skipping { print }
    ' "$CHANGELOG_FILE" > "$existing_file"
  else
    printf '# Changelog\n\n' > "$existing_file"
  fi
  {
    printf '# Changelog\n\n'
    cat "$unreleased_file"
    printf '\n'
    cat "$existing_file"
  } > "$temporary_file"
fi

if [[ -f "$CHANGELOG_FILE" ]] && cmp --silent "$temporary_file" "$CHANGELOG_FILE"; then
  printf '%s is already current\n' "$CHANGELOG_FILE"
  exit 0
fi

cp -- "$temporary_file" "$CHANGELOG_FILE"
git config user.name "$GIT_USER_NAME"
git config user.email "$GIT_USER_EMAIL"
git add -- "$CHANGELOG_FILE"
if git diff --cached --quiet -- "$CHANGELOG_FILE"; then
  printf '%s produced no changes\n' "$CHANGELOG_FILE"
  exit 0
fi

git commit --message 'chore(release): update changelog'
git push origin "HEAD:$TARGET_BRANCH"
