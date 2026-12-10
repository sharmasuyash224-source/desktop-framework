#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd -P)"
BACKUP="$HOME/.local/state/desktop-framework/backups/$(date +%Y%m%d-%H%M%S)"
APPS=(waybar hyprlock rofi powermenu swaync)
DRY=false

case "${1:-}" in
    --dry-run) DRY=true ;;
    "") ;;
    *) echo "Usage: ./install.sh [--dry-run]"; exit 1 ;;
esac

for name in desktop "${APPS[@]}"; do
    if [[ "$ROOT/" == "$HOME/.config/$name/"* ]]; then
        echo "Move this repository out of ~/.config/$name first." >&2
        exit 1
    fi
done

run() { if $DRY; then echo "would run: $*"; else "$@"; fi; }

keep() { # keep <mv|cp> <path under HOME>
    run mkdir -p "$(dirname "$BACKUP/$2")"
    run "$1" "$HOME/$2" "$BACKUP/$2"
}

link() { # link <source> <path under HOME>
    local dst="$HOME/$2"
    [[ -L "$dst" && "$(readlink "$dst")" == "$1" ]] && return 0
    if [[ -e "$dst" || -L "$dst" ]]; then keep mv "$2"; fi
    run ln -s "$1" "$dst"
}

for cmd in hyprctl hyprpaper hyprlock waybar rofi swaync wallust jq playerctl nmcli bluetoothctl wpctl; do
    command -v "$cmd" >/dev/null || echo "warning: '$cmd' is not installed"
done

run mkdir -p "$HOME/.config/desktop-framework" "$HOME/.local/bin"

# First install only: keep the original hyprpaper.conf, which gets rewritten.
if [[ "$(readlink "$HOME/.config/desktop" || true)" != "$ROOT/desktop" && -f "$HOME/.config/hypr/hyprpaper.conf" ]]; then
    keep cp .config/hypr/hyprpaper.conf
fi

link "$ROOT/desktop" .config/desktop
for app in "${APPS[@]}"; do
    link "$ROOT/desktop/configs/$app" ".config/$app"
done
link "$HOME/.config/desktop/scripts/desktop.sh" .local/bin/desktop

# Starting colors, replaced by Wallust on the first wallpaper change.
while IFS= read -r file; do
    dst="$ROOT/desktop/configs/${file#"$ROOT/desktop/wallust/defaults/"}"
    if [[ ! -e "$dst" ]]; then run cp --remove-destination "$file" "$dst"; fi
done < <(find "$ROOT/desktop/wallust/defaults" -type f)

if [[ ! -e "$HOME/.config/desktop-framework/config.sh" ]]; then
    run cp "$ROOT/config.example.sh" "$HOME/.config/desktop-framework/config.sh"
fi

echo
$DRY && { echo "Dry run: nothing was changed."; exit 0; }
[[ -d "$BACKUP" ]] && echo "Your previous configs are in $BACKUP"
[[ ":$PATH:" == *":$HOME/.local/bin:"* ]] || echo "Add ~/.local/bin to your PATH."
echo "Installed. Next: desktop validate"
