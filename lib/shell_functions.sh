#!/usr/bin/env bash
# Small helpers for directory changes and file size checks.
# Source this file from .bashrc.

mkcd() {
  if [ "$#" -ne 1 ]; then
    printf 'usage: mkcd <directory>\\n' >&2
    return 2
  fi
  mkdir -p -- "$1" && cd -- "$1"
}

cdup() {
  local levels=${1:-1}
  if ! [[ "$levels" =~ ^[0-9]+$ ]] || [ "$levels" -lt 1 ]; then
    printf 'usage: cdup [levels>=1]\\n' >&2
    return 2
  fi
  local target=""
  local i
  for ((i = 0; i < levels; i++)); do
    target="../$target"
  done
  cd -- "$target"
}

file_size_bytes() {
  if [ "$#" -ne 1 ]; then
    return 2
  fi
  if [ ! -f "$1" ]; then
    return 1
  fi
  wc -c < "$1" | tr -d '[:space:]'
}

is_large_file() {
  if [ "$#" -lt 1 ] || [ "$#" -gt 2 ]; then
    return 2
  fi
  local path=$1
  local warn_mb=${SIZE_WARN_MB:-10}
  local limit=${2:-$((warn_mb * 1024 * 1024))}
  local bytes
  bytes=$(file_size_bytes "$path") || return 2
  [ "$bytes" -gt "$limit" ]
}

list_large_files() {
  local dir=${1:-.}
  local warn_mb=${SIZE_WARN_MB:-10}
  local limit=${2:-$((warn_mb * 1024 * 1024))}
  if [ ! -d "$dir" ]; then
    return 1
  fi
  find "$dir" -maxdepth 1 -type f -size +"$limit"c -print | sort
}
