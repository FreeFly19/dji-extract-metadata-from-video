import argparse
import csv
import json
import re
from datetime import datetime, timezone


def datetime_to_timestamp(dt_str):
    dt = datetime.strptime(dt_str, '%Y:%m:%d %H:%M:%S.%fZ').replace(tzinfo=timezone.utc)
    return f"{dt.timestamp():.3f}"


def dms_to_decimal(dms_str):
    match = re.match(r"(\d+)\s+deg\s+(\d+)'\s+([\d.]+)\"\s+([NSEW])", dms_str)
    if not match:
        return None
    degrees, minutes, seconds, direction = match.groups()
    decimal = float(degrees) + float(minutes) / 60 + float(seconds) / 3600
    if direction in ('S', 'W'):
        decimal = -decimal
    return round(decimal, 8)


FIELDS = [
    'Frame',
    'DroneRoll', 'DronePitch', 'DroneYaw',
    'AbsoluteAltitude', 'RelativeAltitude',
    'GimbalPitch', 'GimbalYaw',
    'GPSLatitude', 'GPSLongitude',
    'GPSDateTime',
]

GPS_FIELDS = {'GPSLatitude', 'GPSLongitude'}

parser = argparse.ArgumentParser()
parser.add_argument('input', type=str)
parser.add_argument('output', type=str)
args = parser.parse_args()

with open(args.input) as f:
    data = json.load(f)

with open(args.output, 'w', newline='') as f:
    writer = csv.DictWriter(f, fieldnames=FIELDS)
    writer.writeheader()
    for frame_num, doc_id in enumerate(sorted(data, key=lambda x: int(x))):
        doc = data[doc_id]
        row = {}
        for field in FIELDS:
            val = doc.get(field)
            if val is not None and field in GPS_FIELDS:
                val = dms_to_decimal(str(val))
            if val is not None and field == 'GPSDateTime':
                val = datetime_to_timestamp(str(val))
            row[field] = val
        row['Frame'] = frame_num
        writer.writerow(row)
