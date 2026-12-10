#!/usr/bin/env bash

source "$HOME/.config/desktop/core/framework.sh"

CURRENT="$(cat "$STATE_FILE" 2>/dev/null || true)"
if [[ -n "$CURRENT" ]]; then basename "$CURRENT"; else echo "none"; fi
