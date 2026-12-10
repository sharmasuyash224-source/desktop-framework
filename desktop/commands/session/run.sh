#!/usr/bin/env bash

source "$HOME/.config/desktop/core/framework.sh"

start_once() {
    command -v "$1" >/dev/null || { log::warn "$1 is not installed"; return 0; }
    pgrep -x "$1" >/dev/null && return 0
    "$@" >/dev/null 2>&1 &
}

stop_rotation() { pkill -f "commands/wallpaper/run.sh auto" 2>/dev/null || true; }

case "${1:-status}" in
    start)
        log::step "Starting desktop session"
        "$CONFIG_DIR/commands/wallpaper/run.sh" next || log::warn "Wallpaper was not applied"
        start_once waybar
        start_once swaync
        start_once hypridle
        start_once playerctld daemon
        stop_rotation
        if (( WALLPAPER_INTERVAL > 0 )); then
            "$CONFIG_DIR/commands/wallpaper/run.sh" auto >/dev/null 2>&1 &
        fi
        log::success "Desktop session started."
        ;;
    stop)
        stop_rotation
        for p in waybar swaync hypridle hyprpaper playerctld; do pkill -x "$p" 2>/dev/null || true; done
        log::success "Desktop session stopped."
        ;;
    restart) "$0" stop; sleep 1; "$0" start ;;
    status)
        for p in hyprpaper waybar swaync hypridle playerctld; do
            if pgrep -x "$p" >/dev/null; then state=running; else state=stopped; fi
            printf '%-15s %s\n' "$p" "$state"
        done
        ;;
    *) echo "Usage: desktop session start|stop|restart|status" ;;
esac
