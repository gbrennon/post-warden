#!/usr/bin/env bash
set -euo pipefail

readonly GIT_CLIFF_VERSION='2.14.2'
readonly GIT_CLIFF_INSTALL_DIR="${GIT_CLIFF_INSTALL_DIR:-$HOME/.cargo/bin}"

expected_sha512_for_target() {
  case "$1" in
    x86_64)
      printf '%s\n' '26d1f7c8ea2400f2ccb0b2e7f321635f600b583bf4cd1f7afaa5e8c24068ad1088a2504e0a4d9f4333d4bb20a80329327d9462634343ee3af91e1a7fbdc6f18a'
      ;;
    aarch64)
      printf '%s\n' 'fd27768ea76fea8c3ba3f3247fef2f6604988b629f15e48bf40be5eaa08b8fef2e4087cc9c8af16bc522bc19cc369611fa7692101b513f63469ad58522708600'
      ;;
    *)
      printf 'unsupported architecture: %s\n' "$1" >&2
      return 1
      ;;
  esac
}

architecture="$(uname -m)"
case "$architecture" in
  x86_64) target='x86_64-unknown-linux-gnu' ;;
  aarch64) target='aarch64-unknown-linux-gnu' ;;
  *) printf 'unsupported architecture: %s\n' "$architecture" >&2; exit 1 ;;
esac

archive_name="git-cliff-${GIT_CLIFF_VERSION}-${target}.tar.gz"
temporary_directory="$(mktemp -d)"
trap 'rm -rf -- "$temporary_directory"' EXIT
archive_path="$temporary_directory/$archive_name"

curl -fsSL --proto '=https' --tlsv1.2 \
  -o "$archive_path" \
  "https://github.com/orhun/git-cliff/releases/download/v${GIT_CLIFF_VERSION}/${archive_name}"
printf '%s  %s\n' "$(expected_sha512_for_target "$architecture")" "$archive_path" \
  | sha512sum --check --status -
tar -xzf "$archive_path" -C "$temporary_directory"
mkdir -p "$GIT_CLIFF_INSTALL_DIR"
install -m 0755 \
  "$temporary_directory/git-cliff-${GIT_CLIFF_VERSION}/git-cliff" \
  "$GIT_CLIFF_INSTALL_DIR/git-cliff"
