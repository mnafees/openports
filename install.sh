#!/bin/bash
# Install OpenPorts to /Applications and optionally launch on login
set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
APP_NAME="OpenPorts.app"
INSTALL_DIR="/Applications"

echo "Building $APP_NAME..."
bash "$SCRIPT_DIR/build.sh"

echo "Installing to $INSTALL_DIR..."
rm -rf "$INSTALL_DIR/$APP_NAME"
cp -R "$SCRIPT_DIR/$APP_NAME" "$INSTALL_DIR/$APP_NAME"

echo "Launching $APP_NAME..."
open "$INSTALL_DIR/$APP_NAME"

echo ""
echo "Installed: $INSTALL_DIR/$APP_NAME"
echo ""
read -p "Add to Login Items (start on login)? [y/N] " choice
if [[ "$choice" =~ ^[Yy]$ ]]; then
	osascript -e "tell application \"System Events\" to make login item at end with properties {path:\"$INSTALL_DIR/$APP_NAME\", hidden:true}"
	echo "Added to Login Items."
fi

echo "Done!"
