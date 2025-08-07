#!/bin/bash
set -e

# 源 Efinity 环境
if [ -f "/opt/efinity/2024.2/bin/setup.sh" ]; then
    source /opt/efinity/2024.2/bin/setup.sh
fi

# 源 iVerilog
if [ -f "/home/lattice/.local/bin/iverilog" ]; then
    export PATH="/home/lattice/.local/bin:$PATH"
fi

exec "$@"
