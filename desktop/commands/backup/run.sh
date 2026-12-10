#!/usr/bin/env bash

source "$HOME/.config/desktop/core/framework.sh"

BACKUP_DIR="$HOME/DesktopBackups"
BACKUP_FILE="$BACKUP_DIR/desktop-$(date +%Y%m%d-%H%M%S).tar.gz"
mkdir -p "$BACKUP_DIR"

SOURCES=(-C "$CONFIG_DIR" .)
if [[ -d "$HOME/.config/desktop-framework" ]]; then
    SOURCES+=(-C "$HOME/.config" desktop-framework)
fi

tar -czf "$BACKUP_FILE" "${SOURCES[@]}"
log::success "Backup created: $BACKUP_FILE"
