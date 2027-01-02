#!/usr/bin/env bash
set -euo pipefail

release_branch="${RELEASE_BRANCH:?RELEASE_BRANCH is required}"
if [[ ! "$release_branch" =~ ^release/v([0-9]+\.[0-9]+\.[0-9]+)$ ]]; then
  echo 'Release branches must match release/vX.Y.Z' >&2
  exit 1
fi

branch_version="${BASH_REMATCH[1]}"
package_version="$(node -p "require('./package.json').version")"
if [[ "$branch_version" != "$package_version" ]]; then
  echo "Branch version $branch_version does not match package.json $package_version" >&2
  exit 1
fi

echo "Release version $package_version is consistent"
