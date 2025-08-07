#!/bin/bash
set -e

echo "安装系统依赖..."

sudo apt update

# 基础依赖
sudo apt install -y \
    bzip2 tar wget curl unzip \
    libgl1 libglib2.0-0 libxrender1 libxext6 libxt6 \
    libsm6 libice6 libx11-6 libncurses5 libusb-1.0-0 \
    libxrandr2 libxcursor1 libxi6 libgconf-2-4 \
    libcanberra-gtk-module libcanberra-gtk3-module \
    fonts-liberation \
    sudo net-tools iputils-ping vim \
    libnss3 libasound2 libxkbfile1 \
    libxcb-cursor0 libxcb-xinerama0 \
    libxcb-icccm4 libxcb-image0 libxcb-keysyms1 \
    libxcb-render-util0 libxcb-shape0 libxkbcommon-x11-0 \
    libegl1 libxdamage1

sudo apt clean
rm -rf /var/lib/apt/lists/*
