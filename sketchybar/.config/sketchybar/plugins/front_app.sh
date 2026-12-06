#!/usr/bin/env bash
source "$HOME/.config/sketchybar/plugins/colors.sh"
app="${INFO:-$(/opt/homebrew/bin/aerospace list-windows --focused --format '%{app-name}' 2>/dev/null)}"
/opt/homebrew/bin/sketchybar --set "$NAME" label="$app" label.color=$TEXT
