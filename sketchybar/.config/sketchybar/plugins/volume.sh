#!/usr/bin/env bash
vol="${INFO:-$(osascript -e 'output volume of (get volume settings)')}"
if [[ $vol == 0 || $vol == missing* ]]; then icon=$''
elif ((vol < 34)); then icon=$''
else icon=$''
fi
/opt/homebrew/bin/sketchybar --set "$NAME" icon="$icon" label="${vol}%"
