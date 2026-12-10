#!/usr/bin/env bash

source "$HOME/.config/desktop/core/framework.sh"

desktop::require_directory "$WALLPAPER_DIR"
for cmd in hyprpaper wallust jq; do desktop::require_command "$cmd"; done
log::success "Wallpaper module healthy"
