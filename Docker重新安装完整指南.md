# Docker 重新安装完整指南

## 📋 目标

卸载当前通过Snap安装的Docker，重新安装标准Docker（官方方法），解决sudo权限问题。

---

## ⚠️ 重要提示

**在执行以下步骤前，请确保：**
1. 已保存所有重要数据
2. 了解当前Docker中运行的容器（如果有重要数据需要备份）
3. 知道镜像名称（ipadsse302/tigerlabs_env:latest 可以重新下载）

---

## 第一步：检查当前Docker状态

### 1.1 查看Docker版本和安装方式

```bash
docker --version
which docker
snap list | grep docker
```

### 1.2 查看当前容器和镜像

```bash
# 查看运行中的容器
docker ps

# 查看所有容器
docker ps -a

# 查看镜像
docker images
```

**记录重要信息**：
- 镜像名称：`ipadsse302/tigerlabs_env:latest`
- 容器ID（如果有需要保留的）

---

## 第二步：停止Docker服务

### 2.1 停止所有运行中的容器

```bash
# 停止所有容器
docker stop $(docker ps -q) 2>/dev/null || echo "没有运行中的容器"

# 查看确认
docker ps
```

### 2.2 停止Snap Docker服务

```bash
sudo snap stop docker
```

---

## 第三步：卸载Snap Docker

### 3.1 卸载Docker Snap包

```bash
sudo snap remove docker
```

**等待卸载完成**（可能需要几分钟）

### 3.2 清理Snap Docker数据（可选）

```bash
# 查看Snap Docker数据位置
ls -la /var/snap/docker/

# 如果需要完全清理（谨慎操作）
# sudo rm -rf /var/snap/docker
```

**注意**：清理数据会删除所有镜像和容器，确保不需要后再执行。

---

## 第四步：清理旧Docker配置

### 4.1 删除Docker用户组（如果存在）

```bash
# 查看docker组
getent group docker

# 从docker组移除用户（如果需要）
sudo deluser $USER docker
```

### 4.2 清理Docker相关配置

```bash
# 删除Docker配置文件（如果存在）
sudo rm -rf /etc/docker
sudo rm -rf ~/.docker
```

---

## 第五步：安装标准Docker（官方方法）

### 5.1 更新系统包

```bash
sudo apt update
sudo apt upgrade -y
```

### 5.2 安装必要的依赖

```bash
sudo apt install -y \
    ca-certificates \
    curl \
    gnupg \
    lsb-release
```

### 5.3 添加Docker官方GPG密钥

```bash
sudo mkdir -p /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg
```

### 5.4 设置Docker仓库

```bash
echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu \
  $(lsb_release -cs) stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
```

### 5.5 安装Docker Engine

```bash
sudo apt update
sudo apt install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
```

**等待安装完成**（可能需要几分钟）

---

## 第六步：配置Docker权限

### 6.1 启动Docker服务

```bash
sudo systemctl start docker
sudo systemctl enable docker
```

### 6.2 将用户添加到docker组

```bash
sudo usermod -aG docker $USER
```

### 6.3 应用组权限更改

```bash
# 方法1：重新登录（推荐）
# 退出当前会话，重新登录

# 方法2：使用newgrp（临时）
newgrp docker
```

### 6.4 验证权限配置

```bash
# 测试docker命令（不需要sudo）
docker ps

# 如果成功，说明权限配置正确
```

---

## 第七步：验证Docker安装

### 7.1 检查Docker版本

```bash
docker --version
docker compose version
```

### 7.2 测试Docker运行

```bash
# 运行Hello World测试
docker run hello-world
```

**预期输出**：看到"Hello from Docker!"消息

### 7.3 检查Docker服务状态

```bash
sudo systemctl status docker
```

---

## 第八步：重新配置Tiger Compiler环境

### 8.1 拉取Tiger Compiler镜像

```bash
cd /home/ric/projects/work/hardcore_underlying/tiger-compiler
docker pull ipadsse302/tigerlabs_env:latest
```

### 8.2 验证QEMU配置（ARM64系统需要）

```bash
# 检查QEMU是否已安装
which qemu-x86_64-static

# 如果未安装，安装QEMU
sudo apt install -y qemu-user-static

# 配置binfmt
docker run --privileged --rm tonistiigi/binfmt --install amd64
```

### 8.3 测试容器启动

```bash
# 测试容器能否正常启动
docker run --platform linux/amd64 --rm ipadsse302/tigerlabs_env:latest echo "测试成功"
```

---

## 第九步：恢复Makefile配置

### 9.1 检查Makefile

确保Makefile中的docker-run命令正确：

```makefile
docker-run:
	docker run --platform linux/amd64 -it --privileged -p 2222:22 \
		-v $(shell pwd):/home/stu/tiger-compiler ipadsse302/tigerlabs_env:latest \
		bash -c "sudo service ssh restart 2>/dev/null || true && sudo usermod --password \$$(echo 123 | openssl passwd -1 -stdin) stu 2>/dev/null || true && su - stu"
```

### 9.2 测试完整流程

```bash
# 测试make docker-run
make docker-run
```

**预期结果**：
- 容器成功启动
- 进入stu用户的shell
- 没有sudo错误

---

## 🔍 故障排查

### 问题1：docker命令找不到

**解决**：
```bash
# 检查Docker是否安装
which docker

# 检查PATH
echo $PATH

# 重新加载shell配置
source ~/.bashrc
```

### 问题2：权限被拒绝

**解决**：
```bash
# 确认用户在docker组中
groups | grep docker

# 如果不在，重新添加
sudo usermod -aG docker $USER
newgrp docker

# 或者重新登录
```

### 问题3：Docker服务无法启动

**解决**：
```bash
# 查看服务状态
sudo systemctl status docker

# 查看日志
sudo journalctl -u docker

# 重启服务
sudo systemctl restart docker
```

### 问题4：镜像下载失败

**解决**：
```bash
# 检查网络连接
ping docker.io

# 使用国内镜像（如果需要）
# 配置Docker镜像加速器
```

---

## ✅ 验证清单

完成安装后，确认以下项目：

- [ ] Docker版本正确显示
- [ ] `docker ps` 不需要sudo
- [ ] `docker run hello-world` 成功
- [ ] Docker服务正在运行
- [ ] 用户已加入docker组
- [ ] Tiger Compiler镜像已下载
- [ ] QEMU已配置（ARM64系统）
- [ ] `make docker-run` 可以正常启动容器

---

## 📝 安装前后对比

### 安装前（Snap Docker）
- 安装方式：Snap
- 数据位置：`/var/snap/docker/common/var-lib-docker`
- 权限问题：sudo setuid限制
- 服务管理：`snap start/stop docker`

### 安装后（标准Docker）
- 安装方式：官方APT仓库
- 数据位置：`/var/lib/docker`
- 权限：标准Linux权限管理
- 服务管理：`systemctl start/stop docker`

---

## 🎯 下一步

安装完成后：

1. **测试Tiger Compiler环境**
   ```bash
   make docker-run
   cd /home/stu/tiger-compiler
   make gradelab1
   ```

2. **开始开发工作**
   - 在宿主机编辑代码
   - 在容器内编译测试

3. **如有问题，参考故障排查部分**

---

**文档创建时间**：2025-11-10  
**适用系统**：Ubuntu (ARM64/x86_64)  
**Docker版本**：最新稳定版

