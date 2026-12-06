#!/usr/bin/env bash
SB=/opt/homebrew/bin/sketchybar
CACHE="$HOME/.cache/sketchybar/wifi_net"

if [[ -z "$(ipconfig getifaddr en0)" ]]; then
  rm -f "$CACHE"
  $SB --set "$NAME" icon=$'\xef\x81\x9e' label.drawing=off
  exit 0
fi

mkdir -p "${CACHE%/*}"
now="$(date +%s)"
read -r ib ob < <(netstat -ibn -I en0 | awk '$3 ~ /^<Link#/ {print $7, $10; exit}')
[[ -f $CACHE ]] && read -r pt pi po < "$CACHE"

if [[ -n "$pt" ]] && (( now - pt < 1 )); then exit 0; fi
echo "$now $ib $ob" > "$CACHE"

label="$(awk -v now="$now" -v pt="${pt:-0}" -v ib="$ib" -v ob="$ob" -v pi="${pi:-0}" -v po="${po:-0}" '
function fmt(b,  s) {
  if (b >= 1048576) { s = sprintf("%.1f", b / 1048576); sub(/\.0$/, "", s); return s "M" }
  if (b >= 1024)    { s = sprintf("%.1f", b / 1024);    sub(/\.0$/, "", s); return s "K" }
  return sprintf("%d", b) "B"
}
BEGIN {
  dt = now - pt; di = ib - pi; do_ = ob - po
  if (pt == 0 || dt <= 0 || di < 0) di = 0
  if (pt == 0 || dt <= 0 || do_ < 0) do_ = 0
  if (dt <= 0) dt = 1
  printf "↓%s ↑%s", fmt(di / dt), fmt(do_ / dt)
}')"

$SB --set "$NAME" icon=$'\xef\x87\xab' label.drawing=on label="$label"
