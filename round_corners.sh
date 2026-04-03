#!/bin/bash
set -e

INPUT_FILE=$1
OUTPUT_FILE=$2
RADIUS_PERCENT=22.5 # Apple standard squircle corner radius relative to width

if [ -z "$INPUT_FILE" ] || [ -z "$OUTPUT_FILE" ]; then
    echo "Usage: $0 <input.png> <output.png>"
    exit 1
fi

echo "Processing $INPUT_FILE..."

# 1. Ensure the image is a square and 1024x1024
# 2. Add standard macOS squircle rounded corners (transparent outside)
magick "$INPUT_FILE" \
    -resize 1024x1024\! \
    \( +clone -alpha extract \
       -draw "fill black polygon 0,0 0,1024 1024,1024 1024,0 fill white roundrectangle 0,0 1024,1024 230,230" \
    \) -alpha off -compose CopyOpacity -composite \
    "$OUTPUT_FILE"

echo "Done! Transparent rounded icon created at $OUTPUT_FILE"
