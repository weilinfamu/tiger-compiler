#!/bin/bash
# Docker 重新安装脚本
# 用于卸载Snap Docker并安装标准Docker

set -e  # 遇到错误立即退出

echo "=========================================="
echo "Docker 重新安装脚本"
echo "=========================================="
echo ""

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# 步骤1：检查当前状态
echo -e "${YELLOW}[步骤1/9] 检查当前Docker状态${NC}"
echo "----------------------------------------"
docker --version 2>/dev/null && echo "✓ Docker已安装" || echo "✗ Docker未安装"
which docker && echo "✓ Docker路径: $(which docker)" || echo "✗ Docker未找到"
snap list | grep docker && echo "✓ 检测到Snap Docker" || echo "✗ 未检测到Snap Docker"
echo ""

# 步骤2：停止所有容器
echo -e "${YELLOW}[步骤2/9] 停止所有运行中的容器${NC}"
echo "----------------------------------------"
RUNNING_CONTAINERS=$(docker ps -q 2>/dev/null || true)
if [ -n "$RUNNING_CONTAINERS" ]; then
    echo "发现运行中的容器，正在停止..."
    docker stop $RUNNING_CONTAINERS
    echo "✓ 所有容器已停止"
else
    echo "✓ 没有运行中的容器"
fi
echo ""

# 步骤3：停止Snap Docker服务
echo -e "${YELLOW}[步骤3/9] 停止Snap Docker服务${NC}"
echo "----------------------------------------"
if snap list | grep -q docker; then
    sudo snap stop docker
    echo "✓ Snap Docker服务已停止"
else
    echo "✓ Snap Docker未运行"
fi
echo ""

# 步骤4：卸载Snap Docker
echo -e "${YELLOW}[步骤4/9] 卸载Snap Docker${NC}"
echo "----------------------------------------"
if snap list | grep -q docker; then
    echo "正在卸载Snap Docker（可能需要几分钟）..."
    sudo snap remove docker
    echo "✓ Snap Docker已卸载"
else
    echo "✓ Snap Docker未安装，跳过"
fi
echo ""

# 步骤5：清理旧配置
echo -e "${YELLOW}[步骤5/9] 清理旧Docker配置${NC}"
echo "----------------------------------------"
# 从docker组移除用户（如果存在）
if groups | grep -q docker; then
    echo "从docker组移除用户..."
    sudo deluser $USER docker 2>/dev/null || true
    echo "✓ 用户已从docker组移除"
fi

# 清理配置文件
echo "清理Docker配置文件..."
sudo rm -rf /etc/docker ~/.docker 2>/dev/null || true
echo "✓ 配置文件已清理"
echo ""

# 步骤6：安装标准Docker
echo -e "${YELLOW}[步骤6/9] 安装标准Docker${NC}"
echo "----------------------------------------"

# 6.1 更新系统包
echo "更新系统包..."
sudo apt update

# 6.2 安装依赖
echo "安装必要依赖..."
sudo apt install -y \
    ca-certificates \
    curl \
    gnupg \
    lsb-release

# 6.3 添加Docker官方GPG密钥
echo "添加Docker官方GPG密钥..."
sudo mkdir -p /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg

# 6.4 设置Docker仓库
echo "设置Docker仓库..."
ARCH=$(dpkg --print-architecture)
CODENAME=$(lsb_release -cs)
echo \
  "deb [arch=${ARCH} signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu \
  ${CODENAME} stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

# 6.5 安装Docker Engine
echo "安装Docker Engine（可能需要几分钟）..."
sudo apt update
sudo apt install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

echo "✓ Docker Engine安装完成"
echo ""

# 步骤7：配置Docker权限
echo -e "${YELLOW}[步骤7/9] 配置Docker权限${NC}"
echo "----------------------------------------"

# 7.1 启动Docker服务
echo "启动Docker服务..."
sudo systemctl start docker
sudo systemctl enable docker
echo "✓ Docker服务已启动并设置开机自启"

# 7.2 将用户添加到docker组
echo "将用户添加到docker组..."
sudo usermod -aG docker $USER
echo "✓ 用户已添加到docker组"

# 7.3 应用组权限（使用newgrp）
echo "应用组权限更改..."
newgrp docker << EOF
echo "✓ 组权限已应用"
docker ps
EOF

echo ""

# 步骤8：验证安装
echo -e "${YELLOW}[步骤8/9] 验证Docker安装${NC}"
echo "----------------------------------------"

# 8.1 检查版本
echo "检查Docker版本..."
docker --version
docker compose version

# 8.2 测试运行
echo "测试Docker运行..."
docker run --rm hello-world > /dev/null 2>&1 && echo "✓ Docker运行正常" || echo "✗ Docker测试失败"

# 8.3 检查服务状态
echo "检查Docker服务状态..."
sudo systemctl status docker --no-pager | head -3

echo ""

# 步骤9：配置Tiger Compiler环境
echo -e "${YELLOW}[步骤9/9] 配置Tiger Compiler环境${NC}"
echo "----------------------------------------"

# 9.1 检查QEMU
if [ "$(uname -m)" = "aarch64" ]; then
    echo "检测到ARM64架构，配置QEMU..."
    sudo apt install -y qemu-user-static
    docker run --privileged --rm tonistiigi/binfmt --install amd64
    echo "✓ QEMU已配置"
fi

# 9.2 拉取镜像
echo "拉取Tiger Compiler镜像..."
cd "$(dirname "$0")"
docker pull ipadsse302/tigerlabs_env:latest
echo "✓ 镜像已下载"

echo ""
echo -e "${GREEN}=========================================="
echo "Docker重新安装完成！"
echo "==========================================${NC}"
echo ""
echo "重要提示："
echo "1. 请重新登录或运行 'newgrp docker' 使组权限生效"
echo "2. 运行 'docker ps' 验证权限（应该不需要sudo）"
echo "3. 运行 'make docker-run' 测试Tiger Compiler环境"
echo ""

