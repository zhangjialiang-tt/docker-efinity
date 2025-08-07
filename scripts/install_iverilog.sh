#!/bin/bash
set -e

echo "安装 iVerilog v11+ 和 GTKWave..."

sudo apt update
sudo apt install -y \
    build-essential autoconf g++ flex bison libtool \
    libreadline-dev libffi-dev zlib1g-dev tcl-dev tk-dev \
    python3-dev libftdi-dev cmake git

cd /tmp
git clone https://github.com/steveicarus/iverilog.git
cd iverilog
git checkout v11-20230428
sh autoconf.sh
./configure --prefix=/home/lattice/.local
make -j$(nproc) && make install

cd /tmp
wget https://github.com/gtkwave/gtkwave/archive/refs/tags/gtkwave-3.3.115.tar.gz
tar -xzf gtkwave-3.3.115.tar.gz
cd gtkwave-gtkwave-3.3.115
./configure --prefix=/home/lattice/.local
make -j$(nproc) && make install

rm -rf /tmp/iverilog /tmp/gtkwave-3.3.115*

echo 'export PATH=/home/lattice/.local/bin:$PATH' >> /home/lattice/.bashrc
