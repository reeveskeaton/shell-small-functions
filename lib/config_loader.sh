#!/usr/bin/env bash
# Flat TOML loader for the shell helpers.
# shellcheck shell=bash

SIZE_WARN_MB=${SIZE_WARN_MB:-10}
PROMPT_GAP=${PROMPT_GAP:-2}

config_load() {
  local config_file=${1:-}
  if [ -z "$config_file" ]; then
    config_file="$HOME/.config/shell-functions/config.toml"
  fi
  if [ ! -r "$config_file" ]; then
    export SIZE_WARN_MB PROMPT_GAP
    return 1
  fi
  local key value
  while IFS='=' read -r key value; do
    key=$(printf '%s' "$key" | tr -d '[:space:]')
    case "$key" in
      ''|'#'*|'['*) continue ;;
    esac
    value=$(printf '%s' "$value" | sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//' -e 's/^"//' -e 's/"$//')
    case "$key" in
      size_warn_mb) SIZE_WARN_MB=$value ;;
      prompt_gap) PROMPT_GAP=$value ;;
    esac
  done < "$config_file"
  export SIZE_WARN_MB PROMPT_GAP
  return 0
}
