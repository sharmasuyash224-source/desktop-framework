#!/usr/bin/env bash

source "$HOME/.config/desktop/core/framework.sh"

if pgrep -x swaync >/dev/null; then
    swaync-client --reload-config >/dev/null
    swaync-client --reload-css >/dev/null
    log::success "SwayNC reloaded."
else
    log::warn "SwayNC is not running."
fi
