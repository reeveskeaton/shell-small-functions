#!/usr/bin/env bash
set -u
set -o pipefail

ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
# shellcheck source=../lib/shell_functions.sh
. "$ROOT/lib/shell_functions.sh"
# shellcheck source=../lib/config_loader.sh
. "$ROOT/lib/config_loader.sh"

PASS=0
FAIL=0
TMP_DIR=$(mktemp -d)
cleanup() { rm -rf "$TMP_DIR"; }
trap cleanup EXIT

ok() {
  PASS=$((PASS + 1))
  printf 'ok %s\\n' "$1"
}

not_ok() {
  FAIL=$((FAIL + 1))
  printf 'not ok %s\\n' "$1"
}

check_eq() {
  local name=$1
  local expected=$2
  local actual=$3
  if [ "$expected" = "$actual" ]; then
    ok "$name"
  else
    not_ok "$name"
    printf '  expected: %s\\n  actual:   %s\\n' "$expected" "$actual"
  fi
}

check_true() {
  local name=$1
  shift
  if "$@"; then
    ok "$name"
  else
    not_ok "$name"
  fi
}

check_false() {
  local name=$1
  shift
  if "$@"; then
    not_ok "$name"
  else
    ok "$name"
  fi
}

test_mkcd() {
  local dir="$TMP_DIR/a/b"
  ( mkcd "$dir" && [ "$PWD" = "$dir" ] )
}

test_cdup() {
  ( cd "$TMP_DIR/a/b" && cdup 1 && [ "$PWD" = "$TMP_DIR/a" ] )
}

check_true "mkcd creates and changes directory" test_mkcd
check_true "cdup moves to parent" test_cdup
check_eq "mkcd requires one path" "2" "$(mkcd >/dev/null 2>&1; printf '%s' "$?")"
check_eq "cdup rejects zero" "2" "$(cdup 0 >/dev/null 2>&1; printf '%s' "$?")"

printf 'hello' > "$TMP_DIR/note.txt"
check_eq "file_size_bytes counts bytes" "5" "$(file_size_bytes "$TMP_DIR/note.txt")"
check_false "is_large_file false below limit" is_large_file "$TMP_DIR/note.txt" 10
check_true "is_large_file true above limit" is_large_file "$TMP_DIR/note.txt" 3
check_eq "missing file size returns 1" "1" "$(file_size_bytes "$TMP_DIR/missing.txt" >/dev/null 2>&1; printf '%s' "$?")"

printf '1234567890' > "$TMP_DIR/big.txt"
check_eq "list_large_files finds file" "$TMP_DIR/big.txt" "$(list_large_files "$TMP_DIR" 5)"

config_load "$ROOT/config.toml"
check_eq "config size default" "10" "$SIZE_WARN_MB"
check_eq "config prompt gap" "2" "$PROMPT_GAP"

printf '\\n%d passed, %d failed\\n' "$PASS" "$FAIL"
[ "$FAIL" -eq 0 ]
