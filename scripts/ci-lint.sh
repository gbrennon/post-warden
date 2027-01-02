#!/usr/bin/env bash
set -euo pipefail

npm run lint

actionlint_dir="${RUNNER_TEMP:-/tmp}/actionlint"
mkdir -p "$actionlint_dir"
bash <(curl -fsSL \
  https://raw.githubusercontent.com/rhysd/actionlint/v1.7.12/scripts/download-actionlint.bash) \
  1.7.12 "$actionlint_dir"
"$actionlint_dir/actionlint" -config-file .actionlint.yaml .forgejo/workflows/*.yml

if ! command -v shellcheck >/dev/null 2>&1; then
  sudo apt-get update
  sudo apt-get install --yes shellcheck
fi

mapfile -d '' shell_scripts < <(find . -type f -name '*.sh' \
  -not -path './node_modules/*' -print0)
if ((${#shell_scripts[@]} == 0)); then
  echo 'No shell scripts to check'
else
  shellcheck "${shell_scripts[@]}"
fi
