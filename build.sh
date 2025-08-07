#!/bin/bash
set -e

echo "构建 Efinity 2024.2 Docker 镜像..."

docker build \
  --build-arg UBUNTU_VERSION=22.04 \
  --build-arg EF_VERSION=2024.2 \
  --build-arg EF_TAR=efinity-2024.2-linux_x64.tar.bz2 \
  --build-arg APPLY_PATCH=true \
  --build-arg PATCH_ZIP=efinity-2024.2-patch.zip \
  -t efinity:2024.2-patched \
  .

echo "✅ 构建完成：efinity:2024.2-patched"
