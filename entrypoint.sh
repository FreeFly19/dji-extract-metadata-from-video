#!/bin/bash
set -e

FILENAME="$1"
if [ -z "$FILENAME" ]; then
    echo "Usage: docker run -v /path/to/videos:/input -v /path/to/output:/output dji-exiftool <video_filename>"
    exit 1
fi

BASENAME="${FILENAME%.*}"

echo "Running exiftool on /input/$FILENAME ..."
exiftool -json -ee -G3 "/input/$FILENAME" > "/output/${BASENAME}_raw.json"

echo "Running convert_json.py ..."
python3 /app/convert_json.py "/output/${BASENAME}_raw.json" "/output/${BASENAME}_processed.json"

echo "Done. Output files:"
echo "  /output/${BASENAME}_raw.json"
echo "  /output/${BASENAME}_processed.json"
