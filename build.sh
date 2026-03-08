#!/bin/bash
# Build OpenPorts menu bar app from main.js
set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
APP="$SCRIPT_DIR/OpenPorts.app"

# Kill running instance if any
pkill -f "OpenPorts.app/Contents/MacOS/applet" 2>/dev/null || true
sleep 1

# Compile stay-open JXA applet
osacompile -l JavaScript -s -o "$APP" "$SCRIPT_DIR/main.js"

# Hide from Dock (menu bar only)
/usr/libexec/PlistBuddy -c "Add :LSUIElement bool true" "$APP/Contents/Info.plist" 2>/dev/null || \
/usr/libexec/PlistBuddy -c "Set :LSUIElement true" "$APP/Contents/Info.plist"

echo "Built: $APP"
echo "Run:   open '$APP'"
