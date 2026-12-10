#!/usr/bin/env bash

source "$HOME/.config/desktop/core/framework.sh"

WALL="$(cat "$STATE_FILE" 2>/dev/null || true)"
[[ -f "$WALL" ]] || { log::error "No wallpaper yet. Run: desktop wallpaper random"; exit 1; }

theme::apply "$WALL"
desktop::module_reload_all
