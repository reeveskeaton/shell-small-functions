# shellcheck shell=bash
# Load small shell helpers from this repository.
SHELL_FUNCTIONS_ROOT="${SHELL_FUNCTIONS_ROOT:-$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)}"
. "$SHELL_FUNCTIONS_ROOT/lib/shell_functions.sh"
