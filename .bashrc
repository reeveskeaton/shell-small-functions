# shellcheck shell=bash
# Load helpers and config when this file is sourced.
SHELL_FUNCTIONS_ROOT="${SHELL_FUNCTIONS_ROOT:-$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)}"
if [ -r "$SHELL_FUNCTIONS_ROOT/lib/shell_functions.sh" ]; then
  . "$SHELL_FUNCTIONS_ROOT/lib/shell_functions.sh"
fi
if [ -r "$SHELL_FUNCTIONS_ROOT/lib/config_loader.sh" ]; then
  . "$SHELL_FUNCTIONS_ROOT/lib/config_loader.sh"
  config_load "$SHELL_FUNCTIONS_ROOT/config.toml" || true
fi
