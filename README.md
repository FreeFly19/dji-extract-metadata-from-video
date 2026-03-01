```bash
docker build . -t dji-exiftool
```

```bash
docker run -v /data_space3/dji_dataset/:/dji_dataset -v $(pwd)/data:/data -it dji-exiftool
FILENAME=DJI_20260119101444_0012_D
exiftool -ee3 -api ExtractEmbedded=1 -api RequestAll=3 -json -a -u -G3 /dji_dataset/2026-01-19/${FILENAME}.MP4 > /data/${FILENAME}.json

```