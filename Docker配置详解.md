# Docker 配置完整详解

## 📖 第一部分：Docker 是什么？

### 1.1 基本概念

**Docker** 是一个容器化平台，可以把它理解为：

```
传统方式：
┌─────────────────────────────────┐
│  你的电脑（宿主机）              │
│  - Ubuntu系统                   │
│  - 你的代码                     │
│  - 需要安装：gcc, cmake, ...   │  ← 手动安装，容易出错
│  - 可能版本不兼容               │
└─────────────────────────────────┘

Docker方式：
┌─────────────────────────────────┐
│  你的电脑（宿主机）              │
│  ┌─────────────────────────────┐ │
│  │ Docker容器（隔离环境）      │ │
│  │ - Ubuntu 18.04             │ │
│  │ - 预装好所有工具            │ │  ← 一键启动，环境一致
│  │ - 你的代码（挂载进来）      │ │
│  └─────────────────────────────┘ │
└─────────────────────────────────┘
```

### 1.2 核心概念对比

| 概念 | 类比 | 说明 |
|------|------|------|
| **镜像（Image）** | 安装光盘/模板 | 一个只读的模板，包含运行环境 |
| **容器（Container）** | 运行中的程序 | 镜像的实例，可以运行、停止、删除 |
| **Dockerfile** | 制作光盘的配方 | 描述如何构建镜像的文本文件 |
| **卷挂载（Volume）** | 共享文件夹 | 让容器访问宿主机的文件 |

**简单理解**：
- **镜像** = 一个已经配置好的Ubuntu系统模板
- **容器** = 从这个模板启动的一个运行实例
- **Dockerfile** = 制作这个模板的说明书

---

## 📝 第二部分：Dockerfile 详解

### 2.1 什么是 Dockerfile？

**Dockerfile** 是一个文本文件，包含构建镜像的指令。就像做菜的食谱，告诉Docker：
- 用什么基础系统（Ubuntu 18.04）
- 安装什么软件（gcc, cmake等）
- 创建什么用户
- 设置什么工作目录

### 2.2 项目中的 Dockerfile 逐行解析

让我们看看 `Dockerfile` 的每一行：

```dockerfile
FROM ubuntu:18.04
```
**作用**：指定基础镜像  
**含义**：从Ubuntu 18.04开始构建，就像"基于Ubuntu 18.04系统"

---

```dockerfile
RUN sed -i s@/archive.ubuntu.com/@/mirrors.aliyun.com/@g /etc/apt/sources.list
RUN apt clean
RUN apt update && apt install -y sudo git cmake g++ gcc vim tar gdb flexc++ bisonc++ openssh-server rsync python3.8 python3-pip dos2unix clang-format-10
```
**作用**：配置软件源并安装依赖  
**逐行解释**：
- 第1行：把Ubuntu软件源换成阿里云镜像（下载更快）
- 第2行：清理apt缓存
- 第3行：安装所有需要的工具
  - `cmake`：构建工具
  - `g++/gcc`：C++编译器
  - `flexc++`：词法分析器生成器
  - `bisonc++`：语法分析器生成器
  - `gdb`：调试器
  - 等等...

---

```dockerfile
RUN useradd -ms /bin/bash -G sudo stu
RUN passwd -d stu
```
**作用**：创建用户  
**含义**：
- 创建一个名为`stu`的用户
- 加入sudo组（可以执行sudo命令）
- 删除密码（方便使用）

---

```dockerfile
RUN ln -sf /usr/bin/clang-format-10 /usr/bin/clang-format
```
**作用**：创建软链接  
**含义**：让`clang-format`命令指向`clang-format-10`（版本兼容）

---

```dockerfile
USER stu
WORKDIR /home/stu
```
**作用**：切换用户和工作目录  
**含义**：
- 切换到`stu`用户（不是root）
- 设置工作目录为`/home/stu`

---

```dockerfile
CMD sudo service ssh restart && sudo usermod --password $(echo 123 | openssl passwd -1 -stdin) stu && /bin/bash
```
**作用**：容器启动时执行的命令  
**含义**：
- 启动SSH服务
- 设置stu用户密码为123
- 启动bash shell（让你可以交互使用）

---

### 2.3 Dockerfile 的完整流程

```
1. FROM ubuntu:18.04
   ↓ 下载Ubuntu 18.04基础镜像

2. RUN sed ... (换软件源)
   ↓ 修改配置文件

3. RUN apt install ...
   ↓ 安装所有工具（这一步最耗时）

4. RUN useradd ...
   ↓ 创建用户

5. USER stu
   ↓ 切换到stu用户

6. CMD ...
   ↓ 容器启动时执行这些命令
```

**结果**：得到一个包含所有工具的Ubuntu环境镜像

---

## 🔧 第三部分：完整的Docker配置（不只是Dockerfile！）

### 3.1 Docker配置的完整组成

**Dockerfile只是配置的一部分！** 完整的Docker配置包括：

1. **Dockerfile** - 如何构建镜像
2. **Makefile中的docker命令** - 如何运行容器
3. **卷挂载配置** - 如何共享文件
4. **端口映射** - 如何访问服务

### 3.2 Makefile 中的 Docker 命令解析

让我们看看 `Makefile` 中的关键命令：

#### 3.2.1 构建镜像（docker-build）

```makefile
docker-build:
	docker build -t ipadsse302/tigerlabs_env .
```

**命令解析**：
- `docker build`：构建镜像
- `-t ipadsse302/tigerlabs_env`：给镜像起个名字（标签）
- `.`：使用当前目录的Dockerfile

**作用**：根据Dockerfile构建一个镜像

**什么时候用**：如果你想修改Dockerfile并重新构建镜像

---

#### 3.2.2 拉取镜像（docker-pull）

```makefile
docker-pull:
	docker pull ipadsse302/tigerlabs_env:latest
```

**命令解析**：
- `docker pull`：从Docker Hub下载镜像
- `ipadsse302/tigerlabs_env:latest`：镜像名称和标签

**作用**：下载别人已经构建好的镜像（更快）

**什么时候用**：第一次使用，或者镜像更新了

---

#### 3.2.3 运行容器（docker-run）⭐ 最重要！

```makefile
docker-run:
	docker run --platform linux/amd64 -it --privileged -p 2222:22 \
		-v $(shell pwd):/home/stu/tiger-compiler ipadsse302/tigerlabs_env:latest
```

**逐部分解析**：

##### `docker run`
- 运行容器的命令

##### `--platform linux/amd64`
- **作用**：指定运行AMD64架构的镜像
- **为什么需要**：你的系统是ARM64，但镜像是AMD64，需要QEMU模拟
- **如果没有这个**：会报"exec format error"

##### `-it`
- `-i`：交互模式（可以输入命令）
- `-t`：分配一个终端（显示输出）
- **合起来**：让你可以像普通终端一样使用容器

##### `--privileged`
- **作用**：给容器更多权限
- **为什么需要**：某些操作需要特殊权限（比如SSH服务）

##### `-p 2222:22`
- **作用**：端口映射
- **格式**：`宿主机端口:容器内端口`
- **含义**：把容器内的22端口（SSH）映射到宿主机的2222端口
- **用途**：可以通过SSH连接到容器（虽然通常不需要）

##### `-v $(shell pwd):/home/stu/tiger-compiler`
- **作用**：卷挂载（文件共享）⭐ **这是关键！**
- **格式**：`宿主机路径:容器内路径`
- **含义**：
  - `$(shell pwd)`：当前目录（宿主机上的项目目录）
  - `/home/stu/tiger-compiler`：容器内的挂载点
- **效果**：两个路径指向同一份文件，修改会实时同步

##### `ipadsse302/tigerlabs_env:latest`
- 要运行的镜像名称

---

### 3.3 完整的配置流程图

```
┌─────────────────────────────────────────────────────────┐
│ 1. Dockerfile（构建镜像的配方）                          │
│    - 定义基础系统、安装工具、创建用户                    │
└─────────────────┬───────────────────────────────────────┘
                  │
                  ↓ docker build
┌─────────────────────────────────────────────────────────┐
│ 2. 镜像（Image）                                          │
│    - 一个包含所有工具的Ubuntu环境模板                    │
│    - 名称：ipadsse302/tigerlabs_env:latest              │
└─────────────────┬───────────────────────────────────────┘
                  │
                  ↓ docker run (在Makefile中定义)
┌─────────────────────────────────────────────────────────┐
│ 3. 容器（Container）                                      │
│    - 从镜像启动的运行实例                                │
│    - 配置：                                              │
│      • 平台：linux/amd64 (QEMU模拟)                     │
│      • 权限：--privileged                               │
│      • 端口：2222:22                                    │
│      • 文件挂载：宿主机 ↔ 容器                           │
└─────────────────────────────────────────────────────────┘
```

---

## 🎯 第四部分：关键配置详解

### 4.1 卷挂载（Volume Mount）- 最重要的配置！

**为什么需要卷挂载？**

```
没有卷挂载：
宿主机代码 ──X──> 容器（看不到）
容器编译结果 ──X──> 宿主机（看不到）

有卷挂载：
宿主机代码 ──✓──> 容器（实时同步）
容器编译结果 ──✓──> 宿主机（实时同步）
```

**配置方式**：
```bash
-v $(shell pwd):/home/stu/tiger-compiler
```

**实际效果**：
- 宿主机：`/home/ric/projects/work/hardcore_underlying/tiger-compiler`
- 容器内：`/home/stu/tiger-compiler`
- **它们是同一份文件！**

**验证方法**：
```bash
# 在宿主机
echo "test" > test.txt

# 在容器内
cat /home/stu/tiger-compiler/test.txt
# 输出：test ✓
```

---

### 4.2 平台架构配置

**为什么需要 `--platform linux/amd64`？**

```
你的系统：ARM64架构（Apple M系列芯片或ARM服务器）
镜像：AMD64架构（x86_64）

不兼容！需要QEMU模拟
```

**解决方案**：
1. 安装QEMU：`sudo apt install qemu-user-static`
2. 配置binfmt：`docker run --privileged --rm tonistiigi/binfmt --install amd64`
3. 运行容器时指定平台：`--platform linux/amd64`

**效果**：Docker自动使用QEMU模拟AMD64指令，容器可以运行

---

### 4.3 权限配置

**`--privileged` 的作用**：
- 给容器更多系统权限
- 允许访问设备、修改内核参数等
- 对于需要SSH服务的场景是必需的

**替代方案**（如果不需要SSH）：
```bash
# 可以去掉 --privileged，但可能某些功能不可用
docker run -it -v ... ipadsse302/tigerlabs_env:latest
```

---

## 📊 第五部分：配置总结

### 5.1 配置文件的层次关系

```
Dockerfile（构建阶段）
    ↓
    定义镜像内容
    ↓
镜像（静态模板）
    ↓
Makefile中的docker run命令（运行阶段）
    ↓
    定义如何运行容器
    ↓
容器（运行实例）
```

### 5.2 你需要了解什么？

**必须了解**：
1. ✅ **Dockerfile** - 镜像里有什么
2. ✅ **docker run命令** - 如何启动容器
3. ✅ **卷挂载** - 文件如何共享

**可选了解**：
- 如何修改Dockerfile
- 如何构建自己的镜像
- Docker的高级功能

### 5.3 常见操作对应的配置

| 操作 | 涉及的配置 | 说明 |
|------|-----------|------|
| 第一次使用 | `docker-pull` | 下载镜像 |
| 启动容器 | `docker-run` | 运行容器，配置挂载 |
| 修改代码 | 卷挂载配置 | 文件自动同步 |
| 编译代码 | 容器内的工具 | Dockerfile中安装的 |
| 修改环境 | Dockerfile | 需要重新构建镜像 |

---

## 🔍 第六部分：实际验证配置

### 6.1 查看镜像内容

```bash
# 查看镜像信息
docker images | grep tigerlabs

# 查看镜像的构建历史
docker history ipadsse302/tigerlabs_env:latest
```

### 6.2 查看容器配置

```bash
# 启动容器
make docker-run

# 在容器内查看挂载
mount | grep tiger-compiler

# 查看环境变量
env | grep -i docker
```

### 6.3 验证文件同步

```bash
# 终端1：宿主机
cd /home/ric/projects/work/hardcore_underlying/tiger-compiler
echo "Hello from host" > test-sync.txt

# 终端2：容器内
cat /home/stu/tiger-compiler/test-sync.txt
# 应该看到：Hello from host
```

---

## 💡 总结

### 回答你的问题："只需要了解Dockerfile就行了吗？"

**答案：不够！** 你需要了解：

1. **Dockerfile**（30%）
   - 镜像里有什么工具
   - 如何构建镜像

2. **docker run命令**（50%）⭐ **最重要！**
   - 如何启动容器
   - 卷挂载配置（文件共享）
   - 端口映射
   - 平台架构

3. **基本概念**（20%）
   - 镜像 vs 容器
   - 卷挂载的作用
   - 为什么需要Docker

### 学习建议

**入门阶段**：
- 理解Dockerfile的作用
- 理解docker run命令的参数
- 理解卷挂载的概念

**进阶阶段**：
- 如何修改Dockerfile
- 如何构建自己的镜像
- Docker的高级功能

**现在你可以**：
- 理解为什么`make docker-run`能工作
- 知道代码在哪里（卷挂载）
- 知道如何修改配置（如果需要）

---

**希望这个解释帮助你理解Docker的完整配置！** 🎉

