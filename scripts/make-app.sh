#!/bin/bash
# Builds build/Detour.app, which opens like any other Mac app.
set -euo pipefail
cd "$(dirname "$0")/.."
command -v blood >/dev/null || PATH="$HOME/.blood/bin:$PATH"
# An older Xcode can't link against a newer macOS SDK; the command line tools match the SDK they ship.
clt=/Library/Developer/CommandLineTools
if [ -z "${DEVELOPER_DIR:-}" ] && [ -x "$clt/usr/bin/clang" ]; then export DEVELOPER_DIR="$clt"; fi
version=$(sed -n 's/^ *version: "\(.*\)"$/\1/p' package.blood)
app=build/Detour.app/Contents
mkdir -p "$app/MacOS" "$app/Resources"
rm -f build/detour
blood build --release -o build/detour
# A new file, not new contents: macOS kills a running app whose program changes under it.
rm -f "$app/MacOS/detour"
cp build/detour "$app/MacOS/detour"
cp assets/detour.icns "$app/Resources/detour.icns"
cat > "$app/Info.plist" <<P
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
  <key>CFBundleName</key><string>Detour</string>
  <key>CFBundleDisplayName</key><string>Detour</string>
  <key>CFBundleIdentifier</key><string>io.github.whatthehanan.detour</string>
  <key>CFBundleExecutable</key><string>detour</string>
  <key>CFBundleIconFile</key><string>detour</string>
  <key>CFBundlePackageType</key><string>APPL</string>
  <key>CFBundleShortVersionString</key><string>$version</string>
  <key>CFBundleVersion</key><string>$version</string>
  <key>LSMinimumSystemVersion</key><string>15.0</string>
  <key>NSHighResolutionCapable</key><true/>
</dict></plist>
P
codesign --force --sign - build/Detour.app
echo "Built build/Detour.app $version"
