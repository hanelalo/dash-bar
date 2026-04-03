#!/bin/bash
set -e

echo "Generating standard icon sizes..."
sips -s format png -z 1024 1024 DashBar.iconset/icon_1024x1024.png --out DashBar.iconset/icon_1024x1024.png
sips -s format png -z 16 16     DashBar.iconset/icon_1024x1024.png --out DashBar.iconset/icon_16x16.png
sips -s format png -z 32 32     DashBar.iconset/icon_1024x1024.png --out DashBar.iconset/icon_16x16@2x.png
sips -s format png -z 32 32     DashBar.iconset/icon_1024x1024.png --out DashBar.iconset/icon_32x32.png
sips -s format png -z 64 64     DashBar.iconset/icon_1024x1024.png --out DashBar.iconset/icon_32x32@2x.png
sips -s format png -z 128 128   DashBar.iconset/icon_1024x1024.png --out DashBar.iconset/icon_128x128.png
sips -s format png -z 256 256   DashBar.iconset/icon_1024x1024.png --out DashBar.iconset/icon_128x128@2x.png
sips -s format png -z 256 256   DashBar.iconset/icon_1024x1024.png --out DashBar.iconset/icon_256x256.png
sips -s format png -z 512 512   DashBar.iconset/icon_1024x1024.png --out DashBar.iconset/icon_256x256@2x.png
sips -s format png -z 512 512   DashBar.iconset/icon_1024x1024.png --out DashBar.iconset/icon_512x512.png
cp DashBar.iconset/icon_1024x1024.png DashBar.iconset/icon_512x512@2x.png

echo "Converting to AppIcon.icns..."
iconutil -c icns DashBar.iconset

echo "Done!"