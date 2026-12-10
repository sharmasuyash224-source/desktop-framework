#!/usr/bin/env bash

DESKTOP_NAME="Desktop Framework"
DESKTOP_VERSION="2.0.0"

CONFIG_DIR="$HOME/.config/desktop"
WAYBAR_DIR="$CONFIG_DIR/configs/waybar"
HYPRLOCK_DIR="$CONFIG_DIR/configs/hyprlock"
ROFI_DIR="$CONFIG_DIR/configs/rofi"
SWAYNC_DIR="$CONFIG_DIR/configs/swaync"
POWERMENU_DIR="$CONFIG_DIR/configs/powermenu"
STATE_FILE="$HOME/.cache/hypr/last_wallpaper"

# Defaults, overridden by the user config
WALLPAPER_DIR="$HOME/Images/w"
MONITOR=""
WALLPAPER_INTERVAL=0

if [[ -f "$HOME/.config/desktop-framework/config.sh" ]]; then
    source "$HOME/.config/desktop-framework/config.sh"
fi
