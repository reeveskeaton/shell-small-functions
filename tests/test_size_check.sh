#!/usr/bin/env bash
set -u

ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
# shellcheck source=../lib/shell_functions.sh
. "$ROOT/lib/shell_functions.sh"

TMP_DIR=$(mktemp -d)
cleanup() { rm -rf "$TMP_DIR"; }
trap cleanup EXIT

printf '12345' > "$TMP_DIR/five.txt"
if is_large_file "$TMP_DIR/five.txt" 5; then
  printf 'expected equal size not to be large\\n' >&2
  exit 1
fi
if ! is_large_file "$TMP_DIR/five.txt" 4; then
  printf 'expected larger size to be large\\n' >&2
  exit 1
fi
printf 'ok size boundary\\n'
