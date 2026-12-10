#!/usr/bin/env bash

set -euo pipefail

case "${1:-}" in
    --system) sudo pacman -Syu ;;
    "") ;;
    *) echo "Usage: desktop update [--system]"; exit 1 ;;
esac

git -C "$HOME/.config/desktop" pull --ff-only
