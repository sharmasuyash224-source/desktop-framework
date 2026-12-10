#!/usr/bin/env bash

mkdir -p "$(dirname "$STATE_FILE")"
pipeline::get wallpaper > "$STATE_FILE"
