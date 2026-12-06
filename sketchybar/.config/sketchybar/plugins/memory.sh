#!/usr/bin/env bash
used="$(memory_pressure | awk '/System-wide memory free percentage/ {gsub("%", "", $NF); print 100 - $NF}')"
/opt/homebrew/bin/sketchybar --set "$NAME" label="${used}%"
