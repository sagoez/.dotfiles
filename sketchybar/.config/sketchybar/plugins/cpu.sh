#!/usr/bin/env bash
pct="$(ps -A -o %cpu | awk -v n="$(sysctl -n hw.ncpu)" '{s+=$1} END {p=s/n; if (p>100) p=100; printf "%d", p}')"
/opt/homebrew/bin/sketchybar --set "$NAME" label="${pct}%"
