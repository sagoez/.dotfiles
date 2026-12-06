#!/usr/bin/env bash
theme="$(cat "$HOME/.config/theme/current" 2>/dev/null || echo darkone)"
/opt/homebrew/bin/sketchybar --set "$NAME" icon=$'\xef\x81\x82' label="$theme"
