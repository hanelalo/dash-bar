#!/bin/bash
set -e

APP_NAME="DashBar"
APP_DIR="$APP_NAME.app"
DMG_NAME="${APP_NAME}.dmg"
VOL_NAME="${APP_NAME} Installer"
TMP_DIR="dmg_tmp"

echo "Creating DMG for $APP_NAME..."

# 1. Ensure the app exists
if [ ! -d "$APP_DIR" ]; then
    echo "Error: $APP_DIR not found. Please run ./build.sh first."
    exit 1
fi

# 2. Clean up previous DMG and temp directory
rm -f "$DMG_NAME"
rm -rf "$TMP_DIR"
mkdir -p "$TMP_DIR"

# 3. Copy the app to the temp directory
cp -r "$APP_DIR" "$TMP_DIR/"

# 4. Create a symlink to Applications folder in the temp directory
# This is what allows users to drag the app into Applications
ln -s /Applications "$TMP_DIR/Applications"

# 5. Create the DMG using hdiutil
echo "Generating $DMG_NAME..."
hdiutil create -volname "$VOL_NAME" \
               -srcfolder "$TMP_DIR" \
               -ov \
               -format UDZO \
               "$DMG_NAME"

# 6. Clean up
rm -rf "$TMP_DIR"

echo "Success! DMG created at $(pwd)/$DMG_NAME"
