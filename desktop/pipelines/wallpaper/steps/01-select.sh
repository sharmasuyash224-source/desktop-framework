#!/usr/bin/env bash

if [[ -n "${WALLPAPER_CHOICE:-}" ]]; then
    WALL="$WALLPAPER_CHOICE"
    [[ -f "$WALL" ]] || { log::error "No such file: $WALL"; exit 1; }
else
    mapfile -t WALLS < <(wallpaper::list)
    [[ ${#WALLS[@]} -gt 0 ]] || { log::error "No wallpapers in $WALLPAPER_DIR"; exit 1; }
    LAST="$(cat "$STATE_FILE" 2>/dev/null || true)"
    while :; do
        WALL="${WALLS[RANDOM % ${#WALLS[@]}]}"
        [[ "$WALL" != "$LAST" || ${#WALLS[@]} -eq 1 ]] && break
    done
fi

pipeline::set wallpaper "$WALL"
