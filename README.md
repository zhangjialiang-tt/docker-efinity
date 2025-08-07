# 📄 Efinity 2024.2 Docker 开发环境

> **全自动构建 | 支持补丁 | USB 下载 | iVerilog + GTKWave | Ubuntu 22.04**

为 Efinix FPGA 开发打造的 **完整、可复用、跨平台** 的 Docker 环境，支持 GUI 和命令行开发、仿真与编程下载。

---

## ✅ 功能特性

| 功能 | 说明 |
|------|------|
| 🛠️ Efinity 版本 | `2024.2` |
| 🧩 补丁支持 | 自动应用 `efinity-2024.2-patch.zip` |
| 🔌 USB 下载 | 支持 `efinity-prog` 通过 USB 编程 |
| 🧪 仿真工具 | iVerilog (v11+) + GTKWave |
| 🖼️ GUI 支持 | `radiant_gui` 图形界面（X11 转发） |
| 🐳 容器化 | 基于 Ubuntu 22.04，一键构建 |
| 🚀 CI/CD 友好 | 支持无头仿真与自动化流程 |

---

## 📦 准备工作

### 1. 下载必要文件（需自行准备）

- `efinity-2024.2-linux_x64.tar.bz2`
  来源：[Lattice 官网](https://www.latticesemi.com)
- `efinity-2024.2-patch.zip`
  来源：Lattice Support Center

> ⚠️ 本项目不包含 Efinity 安装包，需用户自行下载并放入项目根目录。

---

## 🛠️ 构建镜像

```bash
# 赋予脚本执行权限
chmod +x build.sh

# 构建镜像（自动安装补丁 + USB 驱动）
./build.sh
```

> 镜像名称：`efinity:2024.2-patched`

---

## ▶️ 运行容器

### 方式一：使用 `run.sh`（推荐）

```bash
# 启动 GUI（Radiant）
./run.sh radiant_gui

# 启动命令行
./run.sh bash

# 仿真示例
./run.sh iverilog -o test test.v && vvp test

# 编程下载
./run.sh efinity-prog -c usb -o program -f design.bit
```

### 方式二：使用 `docker-compose`

```bash
# 启动 shell
docker-compose run efinity bash

# 启动 GUI
docker-compose run efinity radiant_gui
```

> ✅ 支持 `LM_LICENSE_FILE` 环境变量传递许可证服务器。

---

## 💡 主机配置要求

### 1. 启用 X11（Linux）

```bash
xhost +local:
```

### 2. 插入 FPGA 板卡

- 建议在运行容器前插入板卡
- 若已插入，请在安装驱动后 **重新插拔一次**

---

## 🧰 工具版本验证

```bash
# Efinity 版本
radiant_console -version

# iVerilog 版本
iverilog -v

# 查看 USB 设备
lsusb | grep -i ftdi

# 编程工具帮助
efinity-prog -h
```

---

## 🧱 项目结构

```
efinity-docker/
├── Dockerfile               # 主构建文件
├── build.sh                 # 构建脚本
├── run.sh                   # 运行脚本（支持 GUI）
├── docker-compose.yml       # Compose 配置
├── scripts/                 # 安装脚本
│   ├── install_deps.sh      # 系统依赖
│   ├── install_iverilog.sh  # 编译 iVerilog
│   └── entrypoint.sh        # 容器入口
├── efinity-2024.2-linux_x64.tar.bz2
├── efinity-2024.2-patch.zip
└── .dockerignore
```

---

## 🔄 CI/CD 集成示例（GitHub Actions）

```yaml
- name: Build Efinity Docker
  run: |
    cp ${{ secrets.EFINITY_TAR }} .
    cp ${{ secrets.EFINITY_PATCH }} .
    ./build.sh

- name: Run Simulation
  run: |
    docker run --rm efinity:2024.2-patched \
      iverilog -o test test.v && vvp test
```

> 将安装包作为 GitHub Secrets 上传，避免泄露。

---

## 📝 许可证说明

默认使用环境变量：

```bash
LM_LICENSE_FILE=5000@license-server
```

可在运行时覆盖：

```bash
export LM_LICENSE_FILE=5000@your-license-server
./run.sh
```

---

## 🧹 清理

```bash
# 删除镜像
docker rmi efinity:2024.2-patched

# 删除构建缓存
docker builder prune
```

---

## 📎 支持与反馈

- 问题提交：GitHub Issues
- 邮箱：dev@yourcompany.com
- 内部 Wiki：`/fpga/docker`

---

## 📜 许可

本项目不包含 Lattice 软件。
Efinity® 是 Lattice Semiconductor 的注册商标。
所有脚本仅用于自动化部署，遵守 Lattice EULA。

---

✅ **现在你已拥有一个可立即投入使用的 FPGA 开发 Docker 环境！**

> `/no_think` —— 构建一次，处处运行。