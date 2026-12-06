#!/usr/bin/env bash
SB=/opt/homebrew/bin/sketchybar
AERO=/opt/homebrew/bin/aerospace
source "$HOME/.config/sketchybar/plugins/colors.sh"
ws=${NAME#space.}
focused="${FOCUSED:-$($AERO list-workspaces --focused)}"

if [[ $ws == "$focused" ]]; then
  $SB --set "$NAME" drawing=on background.drawing=on background.color=$ACCENT label.color=$ACCENT_TEXT
elif $AERO list-workspaces --monitor all --empty no | grep -qx "$ws"; then
  $SB --set "$NAME" drawing=on background.drawing=off label.color=$MUTED
else
  $SB --set "$NAME" drawing=off
fi
