#!/bin/bash
# run.sh

xhost +local:

docker run -it --rm \
  --name efinity \
  --device /dev/bus/usb:/dev/bus/usb \
  --device /dev/ttyUSB0:/dev/ttyUSB0 \
  -v /dev:/dev \
  --privileged \
  -e DISPLAY=$DISPLAY \
  -v /tmp/.X11-unix:/tmp/.X11-unix \
  -v $(pwd):/workspace \
  -w /workspace \
  -e LM_LICENSE_FILE=${LM_LICENSE_FILE:-5000@license-server} \
  efinity:2024.2-patched \
  "$@"
