#!/usr/bin/env bash

WALL="$(pipeline::get wallpaper)"
CONF="$HOME/.config/hypr/hyprpaper.conf"
MONITORS="$MONITOR"

if [[ -z "$MONITORS" ]]; then
    MONITORS="$(hyprctl monitors -j 2>/dev/null | jq -r '.[].name' || true)"
fi

mkdir -p "$(dirname "$CONF")"
{
    echo "ipc = true"
    while IFS= read -r name; do
        printf '\nwallpaper {\n    monitor = %s\n    path = %s\n    fit_mode = cover\n}\n' "$name" "$WALL"
    done <<< "$MONITORS"
} > "$CONF"

pkill -x hyprpaper 2>/dev/null || true
hyprpaper -c "$CONF" >/dev/null 2>&1 &
sleep 0.5
