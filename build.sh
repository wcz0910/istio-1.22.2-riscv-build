#!/bin/bash

# 日志文件
LOGFILE="install.log"

# 日志记录函数
log() {
    echo "$(date +'%Y-%m-%d %H:%M:%S') - $1" | tee -a $LOGFILE
}

# 错误处理函数
error_exit() {
    log "Error: $1"
    exit 1
}

# 检查命令是否成功执行
check_command() {
    if [ $? -ne 0 ]; then
        error_exit "Error executing: $1"
    else
        log "Successfully executed: $1"
    fi
}

# 确保脚本在任何错误时退出
set -e

# 询问用户是否执行某一步骤
confirm() {
    while true; do
        read -p "$1 (Y/N): " yn
        case $yn in
            [Yy]* ) return 0;;
            [Nn]* ) return 1;;
            * ) echo "请输入 Y 或 N.";;
        esac
    done
}

# 下载 istio-1.22.2
if confirm "是否下载 istio?"; then
    log "开始下载 istio..."
    if [ ! -d "istio" ]; then
        git clone --branch 1.22.2 https://gitee.com/jasonbus_admin/istio.git
        check_command "git clone --branch 1.22.2 https://gitee.com/jasonbus_admin/istio.git"
    else
        log "istio文件已存在 ，跳过此步骤."
    fi
fi

# 安装 Go 语言
if confirm "是否安装 Go 语言?"; then
    GO_URL="https://gitee.com/jasonbus_admin/go_golang.git"
    log "开始下载 Go 语言..."
    if [ ! -d "go_golang" ]; then
        git clone --branch riscv64-go-1.22.4 ${GO_URL} 
        check_command "git clone --branch riscv64-go-1.22.4 ${GO_URL}"
        log "Go 安装完成."
    else
        log "Go 安装包已经下载，跳过此步骤."
    fi
fi

log "设置 Go 环境变量..."
export GOROOT=$PWD/go_golang/go
export GOPATH=$PWD/go_golang/golang
export PATH=$GOROOT/bin:$GOPATH/bin:$PATH 
export GOSUMDB=off
export GO111MODULE=on
export GOPROXY=https://mirrors.aliyun.com/goproxy/,direct
log "Go 环境变量设置完成."

log "切换目录位置到 istio 文件下"
cd istio
git checkout 1.22.2 

# 下载构建所需的 Docker 镜像
if confirm "是否下载构建所需的 Docker 镜像?"; then
    docker pull registry.cn-hangzhou.aliyuncs.com/riscv64_hzc/istio-build_tools:v1.22.2-20241015
    check_command "docker pull registry.cn-hangzhou.aliyuncs.com/riscv64_hzc/istio-build_tools:v1.22.2-20241015"
fi

# 初始化和构建
if confirm "是否执行构建?"; then
    
    git apply ../istio-1.22.2-riscv.patch
    check_command "git apply ../istio-1.22.2-riscv.patch"

    cp -r  ../out .
    log "proxy和ztunnel已装载"
    
    make init
    check_command "make init"

    make build
    check_command "make build"
fi

log "istio构建完成，结果位于istio/out/linux_riscv64"

