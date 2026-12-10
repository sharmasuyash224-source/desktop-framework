#!/usr/bin/env bash

source "$HOME/.config/desktop/core/framework.sh"

FAILED=0

for module in $(desktop::list_modules); do
    log::step "$module"
    desktop::module_doctor "$module" || FAILED=1
done

echo
if (( FAILED )); then log::error "Doctor found problems."; exit 1; fi
log::success "All modules healthy."
