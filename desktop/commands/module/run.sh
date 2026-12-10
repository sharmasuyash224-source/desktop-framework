#!/usr/bin/env bash

source "$HOME/.config/desktop/core/framework.sh"

ACTION="${1:-list}"
MODULE="${2:-}"

usage() { echo "Usage: desktop module list|info|doctor|status|reload|start|stop [module]"; exit 1; }

case "$ACTION" in
    list) desktop::module_list ;;
    info|doctor|status|reload|start|stop)
        [[ -n "$MODULE" ]] || usage
        [[ -d "$CONFIG_DIR/modules/$MODULE" ]] || { log::error "Module '$MODULE' not found."; exit 1; }
        if [[ "$ACTION" == info ]]; then
            desktop::module_info "$MODULE"
        else
            desktop::module_run "$MODULE" "$ACTION"
        fi
        ;;
    *) usage ;;
esac
