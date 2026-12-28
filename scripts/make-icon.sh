#!/bin/bash
# Makes assets/detour.icns from assets/icon.svg.
set -euo pipefail
cd "$(dirname "$0")/.."
work=$(mktemp -d)
trap 'rm -r "$work"' EXIT
set="$work/detour.iconset"
mkdir "$set"
sips -s format png -z 1024 1024 assets/icon.svg --out "$work/full.png" >/dev/null
for size in 16 32 128 256 512; do
  sips -z $size $size "$work/full.png" --out "$set/icon_${size}x${size}.png" >/dev/null
  sips -z $((size * 2)) $((size * 2)) "$work/full.png" --out "$set/icon_${size}x${size}@2x.png" >/dev/null
done
iconutil -c icns "$set" -o assets/detour.icns
echo "Made assets/detour.icns"
