#!/bin/bash
set -e

FILENAME="$1"
if [ -z "$FILENAME" ]; then
    echo "Usage: docker run -v /path/to/videos:/input -v /path/to/output:/output dji-exiftool <video_filename>"
    exit 1
fi

BASENAME="${FILENAME%.*}"

echo "Running exiftool on /input/$FILENAME ..."
exiftool -ee3 -api ExtractEmbedded=1 -api RequestAll=3 -json -a -u -G3  "/input/$FILENAME" > "/output/${BASENAME}_raw.json"

echo "Running convert_json.py ..."
python3 /app/convert_json.py "/output/${BASENAME}_raw.json" "/output/${BASENAME}_processed.json"

echo "Running extract_location.py ..."
python3 /app/extract_location.py "/output/${BASENAME}_processed.json" "/output/${BASENAME}_location.csv"

echo "Done. Output files:"
echo "  /output/${BASENAME}_raw.json"
echo "  /output/${BASENAME}_processed.json"
echo "  /output/${BASENAME}_location.csv"
