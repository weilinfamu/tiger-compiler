# GitHub仓库初始化指南

## 🎯 目标

为Tiger Compiler项目创建一个新的GitHub仓库，并提交所有文档和配置。

---

## 📋 步骤1：在GitHub上创建新仓库

### 1.1 访问GitHub

1. 打开浏览器，访问 https://github.com
2. 登录你的GitHub账号

### 1.2 创建新仓库

1. 点击右上角的 "+" 按钮
2. 选择 "New repository"

### 1.3 配置仓库

**仓库设置**：
- **Repository name**: `tiger-compiler-setup`（或你喜欢的名字）
- **Description**: `Tiger Compiler Development Environment Setup and Documentation`
- **Visibility**: 
  - Public（公开，推荐用于学习项目）
  - Private（私有，如果你不想公开）
- **不要**勾选 "Initialize this repository with a README"
- **不要**添加 .gitignore 或 license（项目已有）

3. 点击 "Create repository"

---

## 📋 步骤2：准备本地仓库

### 2.1 检查当前Git状态

```bash
cd /home/ric/projects/work/hardcore_underlying/tiger-compiler
git status
```

### 2.2 添加新文档到Git

```bash
# 添加所有新创建的文档
git add Docker重新安装完整指南.md
git add Docker配置详解.md
git add Docker镜像问题详解.md
git add Docker使用快速指南.md
git add 完整操作指南.md
git add 完整流程测试报告.md
git add 快速开始指南.md
git add sudo错误问题解决.md
git add 执行步骤_手动操作.md
git add README_Docker安装.md
git add install-docker.sh
git add Makefile

# 查看将要提交的文件
git status
```

### 2.3 提交更改

```bash
git commit -m "添加Docker环境配置文档和安装脚本

- 添加Docker重新安装完整指南
- 添加Docker配置详解文档
- 添加Docker镜像问题详解
- 添加完整操作指南和测试报告
- 添加sudo错误问题解决方案
- 添加自动化安装脚本
- 修复Makefile中的docker-run命令"
```

---

## 📋 步骤3：连接到GitHub仓库

### 3.1 添加远程仓库

```bash
# 替换 YOUR_USERNAME 为你的GitHub用户名
# 替换 REPO_NAME 为你创建的仓库名
git remote add github https://github.com/YOUR_USERNAME/REPO_NAME.git

# 查看远程仓库
git remote -v
```

### 3.2 推送到GitHub

```bash
# 推送到GitHub（首次推送）
git push -u github lab6

# 或者推送到main分支（如果使用main）
# git push -u github lab6:main
```

**需要输入GitHub用户名和密码（或token）**

---

## 📋 步骤4：创建README.md（如果还没有）

如果项目根目录没有README.md，创建一个：

```bash
cat > README.md << 'EOF'
# Tiger Compiler

Tiger Compiler Development Environment

## 快速开始

### Docker环境配置

1. 查看 [Docker重新安装完整指南.md](Docker重新安装完整指南.md)
2. 或使用自动化脚本：`./install-docker.sh`
3. 详细步骤参考 [执行步骤_手动操作.md](执行步骤_手动操作.md)

### 使用Docker环境

```bash
make docker-run
cd /home/stu/tiger-compiler
make gradelab1
```

## 文档

- [Docker配置详解](Docker配置详解.md) - Docker配置原理
- [Docker使用快速指南](Docker使用快速指南.md) - 快速上手指南
- [完整操作指南](完整操作指南.md) - 详细操作步骤
- [Docker镜像问题详解](Docker镜像问题详解.md) - 镜像相关问题

## 问题排查

- [sudo错误问题解决](sudo错误问题解决.md) - sudo权限问题
- [Docker重新安装完整指南](Docker重新安装完整指南.md) - 重新安装Docker

EOF

git add README.md
git commit -m "添加项目README"
git push github lab6
```

---

## 📋 步骤5：验证

### 5.1 检查GitHub仓库

1. 访问你的GitHub仓库页面
2. 确认所有文件都已上传
3. 检查文档是否可以正常查看

### 5.2 克隆测试（可选）

```bash
# 在另一个目录测试克隆
cd /tmp
git clone https://github.com/YOUR_USERNAME/REPO_NAME.git test-clone
cd test-clone
ls -la
```

---

## 📝 提交的文件列表

以下文件将被提交到GitHub：

### 文档文件
- `Docker重新安装完整指南.md` - 完整的Docker安装指南
- `Docker配置详解.md` - Docker配置原理详解
- `Docker镜像问题详解.md` - 镜像相关问题
- `Docker使用快速指南.md` - 快速上手指南
- `完整操作指南.md` - 详细操作步骤
- `完整流程测试报告.md` - 测试结果报告
- `快速开始指南.md` - 快速开始指南
- `sudo错误问题解决.md` - sudo问题解决方案
- `执行步骤_手动操作.md` - 手动执行步骤
- `README_Docker安装.md` - Docker安装说明

### 脚本文件
- `install-docker.sh` - 自动化安装脚本

### 配置文件
- `Makefile` - 修复后的Makefile

---

## 🔐 GitHub认证

### 使用Personal Access Token

如果GitHub要求使用token而不是密码：

1. 访问 https://github.com/settings/tokens
2. 点击 "Generate new token (classic)"
3. 选择权限：至少需要 `repo` 权限
4. 生成token并保存
5. 推送时使用token作为密码

---

## ✅ 完成检查清单

- [ ] GitHub仓库已创建
- [ ] 所有文档已添加到Git
- [ ] 已提交更改
- [ ] 已连接到GitHub远程仓库
- [ ] 已推送到GitHub
- [ ] GitHub上可以查看所有文件
- [ ] README.md已创建（如果需要）

---

**文档创建时间**：2025-11-10

