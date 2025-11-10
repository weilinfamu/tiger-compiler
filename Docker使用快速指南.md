# Tiger-Compiler Docker 快速上手指南

## 🎯 一分钟快速开始

如果你急着开始，只需要记住这4步：

```bash
# 1. 进入项目目录
cd /home/ric/projects/work/hardcore_underlying/tiger-compiler

# 2. 配置Docker权限（只需做一次）
sudo usermod -aG docker $USER
newgrp docker

# 3. 拉取并运行Docker容器
make docker-run

# 4. 在容器内编译运行
cd /home/stu/tiger-compiler
make gradelab1
```

---

## 📚 什么是Docker？（5分钟理解）

### 打个比方

想象你要给朋友寄一台电脑：
- **传统方式**：寄主机、显示器、键盘、鼠标...非常麻烦
- **Docker方式**：把所有东西打包进一个"集装箱"，朋友收到后直接用

**Docker就是这个"集装箱"**：
- 把程序和它需要的所有环境（编译器、库、工具）打包在一起
- 在任何安装了Docker的电脑上都能运行
- 不用担心"在我电脑上能跑，为什么在你电脑上不行"

### 为什么Tiger项目要用Docker？

Tiger编译器需要这些工具：
- ✅ gcc/g++ 编译器
- ✅ cmake 构建工具
- ✅ flexc++ 词法分析器生成器
- ✅ bisonc++ 语法分析器生成器
- ✅ gdb 调试器

**手动安装**：要花1-2小时，可能还会出错  
**用Docker**：5分钟搞定，保证能用 ✨

---

## 🚀 详细步骤

### 步骤1：检查Docker是否安装

```bash
docker --version
```

如果显示版本号（如 `Docker version 28.4.0`），说明已安装 ✅

如果没安装：
```bash
# Ubuntu/Debian
sudo apt install docker.io

# 或者访问官网：https://docs.docker.com/engine/install/
```

---

### 步骤2：配置Docker权限（重要！）

**问题**：默认情况下，每次运行docker命令都要输入 `sudo`，很麻烦

**解决方法**：把自己加入docker用户组

```bash
# 将当前用户加入docker组
sudo usermod -aG docker $USER

# 重启docker服务
sudo systemctl restart docker

# 使组权限立即生效（不用重启电脑）
newgrp docker

# 验证：现在应该可以不用sudo运行docker了
docker ps
```

**这步只需要做一次！**

---

### 步骤3：拉取Docker镜像

```bash
# 进入tiger-compiler目录
cd /home/ric/projects/work/hardcore_underlying/tiger-compiler

# 拉取镜像（第一次需要下载，大约1-2GB，需要5-10分钟）
docker pull ipadsse302/tigerlabs_env:latest
```

**等待下载完成**，你会看到类似这样的输出：
```
latest: Pulling from ipadsse302/tigerlabs_env
xxxxx: Pull complete
xxxxx: Pull complete
...
Status: Downloaded newer image for ipadsse302/tigerlabs_env:latest
```

**这步也只需要做一次！**镜像下载后会保存在本地。

---

### 步骤4：启动Docker容器

```bash
# 确保在tiger-compiler目录下
cd /home/ric/projects/work/hardcore_underlying/tiger-compiler

# 启动容器（最简单的方式）
make docker-run
```

**成功启动后**，你的终端提示符会变成：
```
stu@abc123def456:~$
```

🎉 **恭喜！你现在在Docker容器里了！**

这就像进入了一台配置好所有工具的Ubuntu虚拟机。

---

### 步骤5：编译和运行

在容器内执行：

```bash
# 1. 进入项目目录（项目文件已经自动挂载进来了）
cd /home/stu/tiger-compiler

# 2. 查看目录内容，确认文件都在
ls
# 应该能看到：src/  build/  CMakeLists.txt  README.md 等

# 3. 创建构建目录
mkdir -p build
cd build

# 4. 配置项目
cmake ..

# 5. 编译Lab 1
make test_slp

# 6. 运行测试
./test_slp
```

**如果看到测试通过**，说明一切正常！🎊

---

### 步骤6：使用自动化测试

回到项目根目录，使用make命令自动测试：

```bash
cd /home/stu/tiger-compiler

# 测试Lab 1
make gradelab1

# 测试Lab 2（需要先完成Lab 2的代码）
make gradelab2

# 测试所有Lab
make gradeall
```

---

### 步骤7：退出容器

```bash
# 退出容器
exit

# 或者按 Ctrl+D
```

退出后，你又回到了宿主机的终端。

---

### 步骤8：下次如何继续？

**重要**：每次重新开始工作，只需要：

```bash
# 1. 进入项目目录
cd /home/ric/projects/work/hardcore_underlying/tiger-compiler

# 2. 启动容器
make docker-run

# 3. 在容器内继续工作
cd /home/stu/tiger-compiler
cd build
make test_slp
```

**不需要重新下载镜像！**镜像已经在本地了。

---

## 💡 工作流程详解

### 代码在哪里改？

**关键理解**：项目目录是在宿主机和容器之间**共享**的！

```
宿主机路径：/home/ric/projects/work/hardcore_underlying/tiger-compiler
            ↕️ (挂载/同步)
容器内路径：/home/stu/tiger-compiler
```

**这意味着**：
- ✅ 在宿主机用 VS Code 修改代码 → 容器内立即看到变化
- ✅ 在容器内编译生成的文件 → 宿主机也能看到
- ✅ 两边是同一份文件，不需要手动同步

### 推荐的工作方式

```
宿主机（你的Ubuntu桌面）          容器（命令行环境）
─────────────────────            ─────────────────
1. 用编辑器写代码          →      2. 编译代码
   (VS Code, Vim等)                  cd build && make

3. 查看编译结果           ←      4. 运行测试
   (如果有错误提示)                  ./test_slp

5. 继续修改代码           →      6. 重新编译
                                     make
```

**你可以同时开两个终端**：
- 终端1：宿主机，用于git操作、查看文件等
- 终端2：容器内，用于编译和测试

---

## 🔧 常见操作

### 编译单个Lab

```bash
cd /home/stu/tiger-compiler/build

# Lab 1: Straightline Program
make test_slp

# Lab 2: Lexical Analysis
make test_lex

# Lab 3: Parsing
make test_parse

# Lab 4: Semantic Analysis
make test_semant

# Lab 5: Translate to IR
make test_translate

# Lab 5-part2: Code Generation
make test_codegen

# Lab 6: Register Allocation
make tiger-compiler
```

### 运行单个测试用例

```bash
cd /home/stu/tiger-compiler/build

# Lab 2 测试
./test_lex ../testdata/lab2/testcases/merge.tig

# Lab 3 测试
./test_parse ../testdata/lab3/testcases/test01.tig

# Lab 4 测试
./test_semant ../testdata/lab4/testcases/test10.tig
```

### 清理编译文件

```bash
cd /home/stu/tiger-compiler

# 方法1：使用make clean
make clean

# 方法2：删除build目录（更彻底）
rm -rf build
mkdir build
cd build
cmake ..
```

### 使用GDB调试

```bash
cd /home/stu/tiger-compiler/build

# 1. 以Debug模式重新编译
cmake -DCMAKE_BUILD_TYPE=Debug ..
make test_slp

# 2. 启动GDB
gdb ./test_slp

# 3. 在GDB中
(gdb) break main              # 在main函数设置断点
(gdb) run                     # 运行程序
(gdb) next                    # 单步执行（跳过函数）
(gdb) step                    # 单步执行（进入函数）
(gdb) print 变量名             # 查看变量值
(gdb) continue                # 继续运行
(gdb) quit                    # 退出GDB
```

---

## 🐛 常见问题

### Q1: 运行 `make docker-run` 时提示 "permission denied"

**原因**：当前用户没有docker权限

**解决**：
```bash
sudo usermod -aG docker $USER
newgrp docker
# 然后重新运行 make docker-run
```

---

### Q2: 进入容器后，看不到项目文件

**症状**：
```bash
cd /home/stu/tiger-compiler
ls
# 目录是空的
```

**原因**：可能不在正确的目录下启动的容器

**解决**：
```bash
# 1. 退出容器
exit

# 2. 确保在正确的目录
cd /home/ric/projects/work/hardcore_underlying/tiger-compiler
pwd  # 确认路径正确

# 3. 重新启动容器
make docker-run

# 4. 在容器内检查
ls /home/stu/tiger-compiler
# 应该能看到 src/ CMakeLists.txt 等文件
```

---

### Q3: 修改代码后，重新编译没有变化

**可能原因1**：CMake缓存问题

**解决**：
```bash
cd /home/stu/tiger-compiler
rm -rf build
mkdir build && cd build
cmake ..
make
```

**可能原因2**：修改了.lex或.y文件，但没有重新生成

**解决**：
```bash
# .lex和.y文件修改后，需要完全重新编译
make clean
make
```

---

### Q4: 编译时提示 "flexc++ not found" 或 "bisonc++ not found"

**原因**：可能拉取的镜像不正确

**解决**：
```bash
# 1. 退出容器
exit

# 2. 检查镜像
docker images | grep tigerlabs

# 3. 确保镜像名称是 ipadsse302/tigerlabs_env
# 如果不是，重新拉取
docker pull ipadsse302/tigerlabs_env:latest

# 4. 重新运行容器
make docker-run

# 5. 在容器内验证工具是否存在
which flexc++
which bisonc++
# 应该都能显示路径
```

---

### Q5: 如何完全重置，重新开始？

```bash
# 1. 停止并删除所有容器
docker stop $(docker ps -a -q)
docker rm $(docker ps -a -q)

# 2. 删除镜像（如果需要）
docker rmi ipadsse302/tigerlabs_env:latest

# 3. 删除编译文件
cd /home/ric/projects/work/hardcore_underlying/tiger-compiler
rm -rf build

# 4. 重新开始
docker pull ipadsse302/tigerlabs_env:latest
make docker-run
```

---

### Q6: 如何在多个终端中访问同一个容器？

**场景**：你想在一个终端编译，在另一个终端查看文件

**方法1**：后台运行容器，多个终端连接

```bash
# 终端1：后台启动容器
docker run -dt --privileged -p 2222:22 \
    -v $(pwd):/home/stu/tiger-compiler \
    ipadsse302/tigerlabs_env:latest

# 查看容器ID
docker ps
# 记住 CONTAINER ID，例如 abc123def456

# 终端1：连接到容器
docker exec -it abc123def456 bash

# 终端2：也连接到同一个容器
docker exec -it abc123def456 bash

# 现在两个终端都在同一个容器里了！
```

**方法2**：使用tmux（在容器内）

```bash
# 启动容器
make docker-run

# 在容器内安装tmux（只需安装一次）
sudo apt update && sudo apt install -y tmux

# 启动tmux
tmux

# tmux快捷键
# Ctrl+B 然后按 %   : 垂直分屏
# Ctrl+B 然后按 "   : 水平分屏
# Ctrl+B 然后按方向键: 切换窗格
# Ctrl+B 然后按 d   : 后台运行tmux
```

---

## 📊 Docker命令速查表

| 命令 | 作用 | 示例 |
|------|------|------|
| `docker ps` | 查看运行中的容器 | `docker ps` |
| `docker ps -a` | 查看所有容器（含停止的） | `docker ps -a` |
| `docker images` | 查看本地镜像 | `docker images` |
| `docker pull` | 拉取镜像 | `docker pull ipadsse302/tigerlabs_env:latest` |
| `docker run` | 运行容器 | `make docker-run` |
| `docker stop` | 停止容器 | `docker stop abc123` |
| `docker start` | 启动已停止的容器 | `docker start abc123` |
| `docker attach` | 连接到容器 | `docker attach abc123` |
| `docker exec` | 在运行的容器中执行命令 | `docker exec -it abc123 bash` |
| `docker rm` | 删除容器 | `docker rm abc123` |
| `docker rmi` | 删除镜像 | `docker rmi ipadsse302/tigerlabs_env` |
| `docker logs` | 查看容器日志 | `docker logs abc123` |

**注意**：`abc123` 是容器ID的简写（前6位），可以用 `docker ps` 查看完整ID。

---

## 🎓 学习建议

### 第一次使用Docker？

建议花30分钟熟悉基本操作：

1. **练习启动和退出容器**（5分钟）
   - 运行 `make docker-run`
   - 执行 `ls`, `pwd` 等命令熟悉环境
   - 输入 `exit` 退出
   - 重复几次

2. **练习文件共享**（10分钟）
   - 在宿主机创建文件：`echo "test" > test.txt`
   - 进入容器：`make docker-run`
   - 查看文件：`cat /home/stu/tiger-compiler/test.txt`
   - 理解文件是共享的

3. **练习编译流程**（15分钟）
   - 进入容器
   - 创建build目录
   - 运行cmake和make
   - 执行测试程序
   - 观察输出

### 高效使用技巧

1. **设置别名**（可选）
```bash
# 在宿主机的 ~/.bashrc 中添加：
alias tiger-docker='cd /home/ric/projects/work/hardcore_underlying/tiger-compiler && make docker-run'

# 保存后执行
source ~/.bashrc

# 以后只需输入 tiger-docker 就能快速启动容器
```

2. **使用VS Code Remote**（高级）
   - 安装 "Remote - Containers" 插件
   - 可以在VS Code中直接访问容器内的文件
   - 支持在容器内调试

3. **保存容器状态**（可选）
```bash
# 如果你在容器内安装了额外的工具，可以保存为新镜像
docker commit CONTAINER_ID my-tiger-env:v1

# 下次使用自己的镜像启动
docker run -it --privileged -p 2222:22 \
    -v $(pwd):/home/stu/tiger-compiler \
    my-tiger-env:v1
```

---

## ✅ 检查清单

完成以下检查，确保Docker环境配置正确：

- [ ] Docker已安装且版本正常（`docker --version`）
- [ ] 当前用户已加入docker组（`docker ps` 不需要sudo）
- [ ] 镜像已下载（`docker images | grep tigerlabs`）
- [ ] 能成功启动容器（`make docker-run`）
- [ ] 容器内能看到项目文件（`ls /home/stu/tiger-compiler`）
- [ ] 能成功编译Lab 1（`make test_slp`）
- [ ] 能成功运行测试（`./test_slp`）

**如果以上全部打勾，恭喜你，Docker环境配置成功！** 🎉

---

## 📞 获取帮助

如果遇到问题：

1. **查看错误信息**：仔细阅读终端输出的错误信息
2. **查看本文档**："常见问题"部分可能有答案
3. **搜索引擎**：复制错误信息到Google/百度搜索
4. **查看Docker官方文档**：https://docs.docker.com/
5. **查看项目README**：项目的README.md可能有更多信息

---

## 🚀 下一步

Docker环境搭建好后，可以开始学习各个Lab了！

建议阅读：
- `完整学习路线指南.md` - 详细的学习路线和知识点
- `README.md` - Tiger项目的官方说明
- Lab文档（在项目文档目录中）

**祝你学习愉快！** 💪

---

## 附录：不使用Docker的替代方案

如果实在不想用Docker，可以直接在Ubuntu上安装依赖：

```bash
# 安装基本工具
sudo apt update
sudo apt install -y build-essential cmake g++ gcc gdb

# 安装flexc++和bisonc++
sudo apt install -y flexc++ bisonc++

# 编译项目
cd /home/ric/projects/work/hardcore_underlying/tiger-compiler
mkdir build && cd build
cmake ..
make test_slp
```

**注意**：
- ⚠️ 可能遇到版本不兼容问题
- ⚠️ 可能污染系统环境
- ⚠️ 不保证与评测环境一致
- ✅ **强烈推荐使用Docker方案**

---

**文档版本**：v1.0  
**更新日期**：2025-11-08  
**适用于**：Ubuntu 系统 + Docker 环境


