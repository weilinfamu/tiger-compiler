# Docker 重新安装说明

## 🎯 目标

卸载Snap安装的Docker，重新安装标准Docker（官方方法），解决sudo权限问题。

---

## 📋 执行步骤

### 方式1：使用自动化脚本（推荐）

```bash
cd /home/ric/projects/work/hardcore_underlying/tiger-compiler
./install-docker.sh
```

脚本会自动完成所有步骤。

### 方式2：手动执行

参考 `Docker重新安装完整指南.md` 文档，逐步执行。

---

## ⚠️ 重要提示

1. **备份数据**：脚本会自动备份镜像和容器信息
2. **时间**：整个过程需要10-15分钟
3. **网络**：需要稳定的网络连接下载Docker
4. **权限**：需要sudo权限

---

## 📝 执行后验证

安装完成后，运行以下命令验证：

```bash
# 1. 检查Docker版本
docker --version

# 2. 测试权限（应该不需要sudo）
docker ps

# 3. 测试运行
docker run hello-world

# 4. 测试Tiger Compiler
cd /home/ric/projects/work/hardcore_underlying/tiger-compiler
make docker-run
```

---

## 🔍 故障排查

如果遇到问题，参考 `Docker重新安装完整指南.md` 中的故障排查部分。

---

**创建时间**：2025-11-10

