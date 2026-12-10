#!/usr/bin/env bash
# Installs into a throwaway HOME with fake desktop tools. Touches nothing real.
set -euo pipefail

SRC="$(cd "$(dirname "$0")/.." && pwd -P)"
TMP="$(cd "$(mktemp -d)" && pwd -P)"
trap 'rm -rf "$TMP"' EXIT
cp -a "$SRC" "$TMP/repo"

export HOME="$TMP/home" CALLS="$TMP/calls"
export PATH="$TMP/bin:$HOME/.local/bin:$PATH"
mkdir -p "$TMP/bin" "$HOME/.config/waybar" "$HOME/Images/w"
echo mine > "$HOME/.config/waybar/original"
touch "$HOME/Images/w/a.png" "$HOME/Images/w/b b.png" "$CALLS"

stub() { printf '#!/usr/bin/env bash\n%s\n' "$2" > "$TMP/bin/$1"; chmod +x "$TMP/bin/$1"; }
for c in hyprpaper hyprlock waybar rofi swaync wallust swaync-client pkill; do
    stub "$c" "echo \"$c \$*\" >> \"\$CALLS\""
done
stub pgrep 'exit 0'
stub hyprctl "echo '[{\"name\":\"eDP-1\"},{\"name\":\"HDMI-A-1\"}]'"
stub playerctl 'case "$1 $2" in "-l ") echo spotify;; "status -p") echo Playing;; "metadata title") echo "A \"quoted\" song";; esac'

check() { if (set +o pipefail; eval "$2"); then echo "ok   $1"; else echo "FAIL $1"; exit 1; fi; }

"$TMP/repo/install.sh" --dry-run >/dev/null
check "dry run changes nothing" '[[ -f $HOME/.config/waybar/original && ! -e $HOME/.config/desktop ]]'
"$TMP/repo/install.sh" >/dev/null
"$TMP/repo/install.sh" >/dev/null
check "old config is backed up" 'ls $HOME/.local/state/desktop-framework/backups/*/.config/waybar/original >/dev/null'
check "help lists commands" 'desktop help | grep -q wallpaper && desktop >/dev/null'

desktop wallpaper next >/dev/null
first="$(cat "$HOME/.cache/hypr/last_wallpaper")"
check "all monitors configured" '[[ $(grep -c "monitor = " $HOME/.config/hypr/hyprpaper.conf) == 2 ]]'
check "all apps reloaded" 'grep -q "USR2 -x waybar" $CALLS && grep -q "reload-css" $CALLS'
desktop wallpaper next >/dev/null
check "wallpaper does not repeat" '[[ $(cat $HOME/.cache/hypr/last_wallpaper) != "$first" ]]'
check "theme command runs" 'desktop theme >/dev/null'
check "doctor checks every module" 'desktop doctor > $TMP/doctor 2>&1 && grep -q "Waybar Doctor" $TMP/doctor'
check "status is one line per module" '[[ $(desktop status | grep -c "\.png") == 1 ]] && desktop status | grep -q "^wallpaper .*png"'
desktop backup >/dev/null
check "backup has code and settings" 'tar -tzf $HOME/DesktopBackups/*.tar.gz > $TMP/list && grep -q core/framework.sh $TMP/list && grep -q desktop-framework/config.sh $TMP/list'
check "media JSON is valid" 'bash $HOME/.config/waybar/scripts/media.sh | jq -e .text >/dev/null'

"$TMP/repo/uninstall.sh" >/dev/null
check "uninstall restores config" '[[ -f $HOME/.config/waybar/original && ! -L $HOME/.config/waybar && ! -e $HOME/.config/desktop ]]'
echo "All tests passed."
