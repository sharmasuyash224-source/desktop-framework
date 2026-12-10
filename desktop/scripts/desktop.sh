#!/usr/bin/env bash

set -euo pipefail

source "$HOME/.config/desktop/core/framework.sh"

COMMAND="${1:-help}"
shift || true

case "$COMMAND" in
    help|-h|--help) desktop::help; exit 0 ;;
    version|--version) echo "$DESKTOP_VERSION"; exit 0 ;;
esac

RUNNER="$CONFIG_DIR/commands/$COMMAND/run.sh"

if [[ ! -x "$RUNNER" ]]; then
    echo "Unknown command: $COMMAND" >&2
    desktop::help
    exit 1
fi

exec "$RUNNER" "$@"
