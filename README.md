# istio安装及测试脚本使用指南

## 脚本介绍

### build.sh
`build.sh`是用于安装和测试istio的脚本。该脚本会首先安装必要的依赖，然后构建istio-1.22.2。

### install.log
`install.log`存储build.sh的日志

### out/linux_riscv64/release 
`out/linux_riscv64/release存储了构建好的proxy和ztunnel，它们是istio必须的组件。

### istio-1.22.2-riscv.patch
`istio-1.22.2-riscv.patch`是应用在istio 1.22.2分支的riscv适配补丁

## 执行流程

1. **克隆仓库**
   ```bash
   git clone --branch 1.22.2-riscv https://gitee.com/jasonbus_admin/riscv_istio_test.git

2. **安装所需内容并测试、收集数据**
   ```bash
   chmod +x build.sh
   ./build.sh

## 结果存储

1. **构建结果**
   构建结果存储在istio/out/linux_riscv64下
   
