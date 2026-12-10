#!/usr/bin/env bash

source "$HOME/.config/waybar/scripts/lib.sh"

wifi=$(nmcli -t -f ACTIVE,SIGNAL,SSID dev wifi | grep '^yes')

if [[ -n "$wifi" ]]; then
    IFS=':' read -r _ signal ssid <<< "$wifi"
    ssid="${ssid//\\:/:}"

    json "󰖩 $signal%" "SSID: $ssid | Signal: $signal%"
    exit 0
fi

eth=$(nmcli -t -f DEVICE,STATE,TYPE device | awk -F: '$2=="connected" && $3=="ethernet"{print $1}')

if [[ -n "$eth" ]]; then
    ip=$(ip -4 addr show "$eth" | awk '/inet /{print $2}' | cut -d/ -f1)

    printf '{"text":"󰈀","tooltip":"Ethernet | IP: %s"}\n' "$ip"
    exit 0
fi

printf '{"text":"󰖪","class":"disconnected","tooltip":"No Network"}\n'