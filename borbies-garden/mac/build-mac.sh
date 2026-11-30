#!/bin/bash
# Builds "Borbie's Garden.app" for Apple silicon and Intel Macs.
# Needs the Xcode command line tools (run `xcode-select --install` once).
set -euo pipefail
cd "$(dirname "$0")"

APP="build/Borbie’s Garden.app"
rm -rf build
mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources/web"

# Use the newest page from ../web if it is there.
if [ -f ../web/index.html ]; then cp ../web/index.html index.html; fi

swiftc -O -swift-version 5 -target arm64-apple-macos12 -framework Cocoa -framework WebKit -o build/garden-arm64 main.swift
swiftc -O -swift-version 5 -target x86_64-apple-macos12 -framework Cocoa -framework WebKit -o build/garden-x86_64 main.swift
lipo -create -output "$APP/Contents/MacOS/BorbiesGarden" build/garden-arm64 build/garden-x86_64

cp Info.plist "$APP/Contents/Info.plist"
cp AppIcon.icns "$APP/Contents/Resources/AppIcon.icns"
cp index.html "$APP/Contents/Resources/web/index.html"

# Ad-hoc signature so it runs on Apple silicon (not notarized).
codesign --force --deep --sign - "$APP"

# Disk image with the app and an Applications shortcut to drag it onto.
mkdir -p build/dmg
cp -R "$APP" build/dmg/
ln -s /Applications build/dmg/Applications
hdiutil create -volname "Borbie’s Garden" -srcfolder build/dmg -ov -format UDZO build/BorbiesGarden.dmg

echo "Done: $APP"
echo "Disk image to share: mac/build/BorbiesGarden.dmg"
