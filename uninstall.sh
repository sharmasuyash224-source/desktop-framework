#!/usr/bin/env bash

set -euo pipefail
shopt -s nullglob

ROOT="$(cd "$(dirname "$0")" && pwd -P)"
BACKUPS="$HOME/.local/state/desktop-framework/backups"
ITEMS=(.local/bin/desktop .config/waybar .config/hyprlock .config/rofi .config/powermenu .config/swaync .config/desktop)

for rel in "${ITEMS[@]}"; do
    dst="$HOME/$rel"
    [[ -L "$dst" ]] || continue
    target="$(readlink "$dst")"
    if [[ "$target" == "$ROOT/"* || "$target" == "$HOME/.config/desktop/scripts/desktop.sh" ]]; then
        rm "$dst"
    fi
done

# Restore the oldest saved copy of each item (your original).
for rel in "${ITEMS[@]}" .config/hypr/hyprpaper.conf; do
    for backup in "$BACKUPS"/*/; do
        [[ -e "$backup$rel" || -L "$backup$rel" ]] || continue
        if [[ "$rel" == *hyprpaper.conf || ! -e "$HOME/$rel" ]]; then
            mkdir -p "$(dirname "$HOME/$rel")"
            mv "$backup$rel" "$HOME/$rel"
            echo "Restored ~/$rel"
        fi
        break
    done
done

echo "Uninstalled. Your settings remain in ~/.config/desktop-framework."
