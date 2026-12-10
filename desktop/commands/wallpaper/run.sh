#!/usr/bin/env bash

source "$HOME/.config/desktop/core/framework.sh"

case "${1:-help}" in
    random|next) pipeline::run wallpaper ;;
    set)
        [[ -n "${2:-}" ]] || { log::error "Usage: desktop wallpaper set <file>"; exit 1; }
        WALLPAPER_CHOICE="$(realpath "$2")" pipeline::run wallpaper
        ;;
    pick)
        mapfile -t WALLS < <(wallpaper::list)
        CHOICE="$(printf '%s\n' "${WALLS[@]#"$WALLPAPER_DIR"/}" | rofi -dmenu -i -p Wallpaper)" || exit 0
        [[ -n "$CHOICE" ]] && WALLPAPER_CHOICE="$WALLPAPER_DIR/$CHOICE" pipeline::run wallpaper
        ;;
    auto)
        (( WALLPAPER_INTERVAL > 0 )) || { log::error "Set WALLPAPER_INTERVAL in your config first."; exit 1; }
        while sleep "$WALLPAPER_INTERVAL"; do "$0" next || true; done
        ;;
    current|status|doctor) exec "$CONFIG_DIR/modules/wallpaper/$1.sh" ;;
    help) echo "Usage: desktop wallpaper random|next|set <file>|pick|auto|current|status|doctor" ;;
    *) log::error "Unknown wallpaper command: $1"; exit 1 ;;
esac
