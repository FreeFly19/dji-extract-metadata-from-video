```bash
docker build . -t dji-exiftool
```

```bash
docker run -v /data_space3/dji_dataset/2026-01-19:/input -v $(pwd)/output:/output --user $(id -u):$(id -g) -it dji-exiftool DJI_20260119101444_0012_D.MP4
```