#!/usr/bin/env bash
# Send commands to one apksim instance, then take a screenshot scaled to 1280px.
# Usage: HUNT_OUT=<folder> drive.sh PORT NAME [COMMAND...]
#   drive.sh 7101 home-land "rotate landscape" "settle 1500"
# Prints the scaled file and the factor that turns its pixels into device pixels for tap and swipe.
set -euo pipefail

[[ $# -ge 2 ]] || { sed -n '2,5p' "$0" >&2; exit 2; }
port=$1 name=$2; shift 2
out=${HUNT_OUT:?set HUNT_OUT to a scratchpad folder}
mkdir -p "$out"
drive="$(dirname "$(readlink -f "$(command -v apksim)")")/scripts/drive.py"
raw="$out/$name.raw.png" small="$out/$name.png"
rm -f "$raw" "$small"

export APKSIM_DRIVE_TRIES=${APKSIM_DRIVE_TRIES:-100}
python3 "$drive" "$port" "$@" "shot $raw"

width_of() { sips -g pixelWidth "$1" 2>/dev/null | awk '/pixelWidth/ && $2 > 0 {print $2}'; }
for _ in $(seq 1 50); do
  width=$(width_of "$raw"); [[ -n $width ]] && break
  sleep 0.2
done
[[ -n $width ]] || { echo "no readable screenshot at $raw" >&2; exit 1; }

sips -Z 1280 "$raw" --out "$small" >/dev/null
awk -v f="$small" -v a="$width" -v b="$(width_of "$small")" 'BEGIN {printf "%s  (device px = image px x %.3f)\n", f, a / b}'
