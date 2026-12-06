theme="$(cat "$HOME/.local/state/theme/current" 2>/dev/null || echo darkone)"
[[ -f $HOME/.config/sketchybar/colors-$theme.sh ]] || theme=darkone
source "$HOME/.config/sketchybar/colors-$theme.sh"
