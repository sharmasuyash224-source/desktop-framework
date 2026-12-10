#!/usr/bin/env bash

chosen=$(
printf "  Shutdown\n  Reboot\n  Suspend\n  Lock\n  Logout" |
rofi \
-dmenu \
-i \
-no-custom \
-p "Power" \
-config ~/.config/powermenu/config.rasi
)

case "$chosen" in
    "  Shutdown")
        systemctl poweroff
        ;;
    "  Reboot")
        systemctl reboot
        ;;
    "  Suspend")
        systemctl suspend
        ;;
    "  Lock")
        "$HOME/.config/desktop/modules/hyprlock/lock.sh"
        ;;
    "  Logout")
        # Lua configs (Hyprland 0.55+) and older .conf setups use different syntax
        reply="$(hyprctl dispatch 'hl.dsp.exit()' 2>&1)"
        [[ "$reply" == ok* ]] || hyprctl dispatch exit
        ;;
esac
