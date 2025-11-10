# Tiger Compiler 完整学习资源清单

## 🎯 重要说明

### 您提供的CSDN链接分析

**链接**：https://download.csdn.net/download/pc660/3652127

**结论**：❌ **这个不是您需要的资源！**

根据搜索结果，这个链接指向的是：
- 一个RPC框架项目（rpc-tiger）
- 与Tiger编译器**完全无关**
- 主要使用Java语言

---

## ✅ 您本地已有的完整项目

### 您已经拥有正确的项目了！

**项目路径**：
```
/home/ric/projects/work/hardcore_underlying/tiger-compiler
```

**这是来自**：
- 🏫 **上海交通大学 IPADS 实验室**
- 📚 **编译原理课程配套实验**
- 🎓 **正式的教学项目**（不是随便的练习）
- ⭐ **工业级质量**的编译器框架

**项目特点**：
- ✅ 完整的6-7个Lab（从词法到寄存器分配）
- ✅ 完整的测试用例（testdata目录）
- ✅ Docker环境配置
- ✅ 自动化评测脚本
- ✅ 详细的README文档

---

## 📚 必备学习资源（需要下载/阅读）

### 1. **《现代编译原理：C语言描述》（虎书）** ⭐⭐⭐⭐⭐

**作者**：Andrew W. Appel  
**别名**：虎书（Tiger Book）  
**重要性**：★★★★★ **必读！这是Tiger编译器的理论基础**

#### 为什么叫虎书？
- 因为书中的示例语言就叫**Tiger语言**
- 您的项目就是实现这本书的编译器

#### 获取方式：

**方式1：购买正版（推荐）**
- 京东：搜索"现代编译原理 C语言"
- 亚马逊：搜索"Modern Compiler Implementation in C"
- 价格：约80-120元

**方式2：图书馆借阅**
- 各大高校图书馆都有
- ISBN：978-7-115-20040-8（中文版）

**方式3：电子版（仅供学习参考）**
- 搜索关键词：
  ```
  Modern Compiler Implementation in C PDF
  现代编译原理 Andrew Appel PDF
  ```
- 注意：请在学习后购买正版支持作者

#### 配套资源：
```
书籍官网：https://www.cs.princeton.edu/~appel/modern/
作者主页：https://www.cs.princeton.edu/~appel/
```

---

### 2. **上海交大编译原理课程网站** ⭐⭐⭐⭐⭐

**官方网站**：https://ipads.se.sjtu.edu.cn/courses/compilers/

**包含内容**：
- ✅ 每个Lab的详细实验文档
- ✅ 课程PPT
- ✅ 评分标准
- ✅ 环境配置指南
- ✅ FAQ常见问题

**如何访问**：

1. **实验文档**：
   ```
   https://ipads.se.sjtu.edu.cn/courses/compilers/labs.shtml
   ```
   包含：
   - Lab 1: Straight-line Program Interpreter
   - Lab 2: Lexical Analysis
   - Lab 3: Parsing
   - Lab 4: Semantic Analysis
   - Lab 5: Activation Records & Instruction Selection
   - Lab 6: Liveness Analysis & Register Allocation

2. **环境配置**：
   ```
   https://ipads.se.sjtu.edu.cn/courses/compilers/tiger-compiler-environment.html
   ```

3. **课程PPT**（如果公开的话）：
   访问课程首页查看

---

### 3. **《编译原理》（龙书）** ⭐⭐⭐⭐☆

**作者**：Alfred V. Aho, Monica S. Lam, Ravi Sethi, Jeffrey D. Ullman  
**推荐理由**：经典教材，理论更全面

**作用**：
- 补充理论知识
- 深入理解算法原理
- 面试必备参考书

**获取方式**：
- 购买：各大书店
- ISBN：978-7-111-25548-9（中文版第2版）

---

### 4. **x86-64汇编语言参考** ⭐⭐⭐⭐☆

Tiger编译器生成x86-64汇编代码，需要了解基础汇编。

#### 推荐资源：

**A. 《深入理解计算机系统》(CSAPP) 第3章**
- ⭐⭐⭐⭐⭐ 强烈推荐！
- 涵盖x86-64汇编基础
- 包括栈帧、调用约定

**获取方式**：
- 购买正版（人民邮电出版社）
- 英文版：Computer Systems: A Programmer's Perspective

**B. 在线参考手册**
```
Intel x86-64指令集参考：
https://www.intel.com/content/www/us/en/developer/articles/technical/intel-sdm.html

AT&T汇编语法教程：
https://en.wikibooks.org/wiki/X86_Assembly/GAS_Syntax

x86-64寄存器参考：
https://wiki.osdev.org/CPU_Registers_x86-64
```

---

### 5. **C++基础参考** ⭐⭐⭐☆☆

Tiger编译器用C++实现，需要一定C++基础。

#### 您已有C语言基础，只需补充：

**必须掌握**：
- 类和对象
- 继承和多态
- 虚函数
- 指针和引用

**推荐资源**：
- 《C++ Primer》（只看基础部分，前10章）
- C++ Reference：https://en.cppreference.com/

---

## 📁 本地已有资源清单

### 检查您本地的完整资源：

```bash
cd /home/ric/projects/work/hardcore_underlying/tiger-compiler

# 1. 主要代码目录
ls src/
# 应该看到：straightline/ tiger/ 等

# 2. 测试用例
ls testdata/
# 应该看到：lab1/ lab2/ lab3/ lab4/ lab5or6/ 等

# 3. 项目文档
ls doc/
# 可能有一些实验报告示例

# 4. 脚本工具
ls scripts/
# 包含评测脚本 grade.sh 等
```

### 本地资源说明：

| 目录/文件 | 内容 | 用途 |
|----------|------|------|
| `src/straightline/` | Lab 1源码 | 直线式程序解释器 |
| `src/tiger/lex/` | Lab 2源码 | 词法分析器 |
| `src/tiger/parse/` | Lab 3源码 | 语法分析器 |
| `src/tiger/semant/` | Lab 4源码 | 语义分析 |
| `src/tiger/translate/` | Lab 5源码 | 中间代码生成 |
| `src/tiger/codegen/` | Lab 5-part2 | 代码生成 |
| `src/tiger/regalloc/` | Lab 6源码 | 寄存器分配 |
| `testdata/` | 测试用例 | 自动化测试 |
| `scripts/grade.sh` | 评测脚本 | 测试Lab |
| `README.md` | 项目说明 | 使用指南 |
| `Dockerfile` | Docker配置 | 环境搭建 |

---

## 🔍 CSDN上可用的资源

虽然您提供的链接不对，但CSDN上确实有一些相关资源：

### 可能有用的资源（需要自行搜索确认）：

**搜索关键词**：
```
1. "现代编译原理 C语言描述 PDF"
2. "编译原理 龙书 PDF"
3. "CSAPP 深入理解计算机系统"
4. "上海交大 编译原理 实验报告"
```

**注意事项**：
- ⚠️ CSDN资源质量参差不齐
- ⚠️ 下载前查看评论和评分
- ⚠️ 有些可能是不相关的内容
- ⚠️ 建议优先使用官方资源

---

## 📖 推荐的学习资源获取顺序

### 第一优先级（必须）：

1. ✅ **本地tiger-compiler项目**（您已有）
   ```
   /home/ric/projects/work/hardcore_underlying/tiger-compiler
   ```

2. 📚 **上海交大课程网站**（免费在线）
   ```
   https://ipads.se.sjtu.edu.cn/courses/compilers/
   ```

3. 📕 **《现代编译原理》虎书**（购买或借阅）
   - 这是理论基础，必须配合实验学习

### 第二优先级（推荐）：

4. 📘 **《深入理解计算机系统》CSAPP**
   - 第3章：汇编语言
   - 第7章：链接

5. 📗 **《编译原理》龙书**
   - 补充理论知识

### 第三优先级（可选）：

6. 🌐 **在线资源**
   - x86-64汇编手册
   - LLVM文档
   - C++ Reference

---

## 🎓 学习建议

### 理论+实践结合：

```
学习流程：
1. 阅读虎书对应章节
   ↓
2. 看上海交大的Lab文档
   ↓
3. 完成Tiger编译器的Lab
   ↓
4. 理解代码实现
   ↓
5. 完成测试
```

### 每个Lab的学习步骤：

**以Lab 2（词法分析）为例**：

1. **理论学习**（1-2天）
   - 阅读虎书第2章：Lexical Analysis
   - 了解：正则表达式、DFA、NFA

2. **查看实验文档**（半天）
   - 访问：https://ipads.se.sjtu.edu.cn/courses/compilers/labs.shtml
   - 阅读Lab 2的要求和评分标准

3. **代码实现**（2-3天）
   - 查看 `src/tiger/lex/tiger.lex`
   - 补全词法规则
   - 参考flexc++文档

4. **测试验证**（半天）
   ```bash
   cd build
   make test_lex
   ./test_lex ../testdata/lab2/testcases/test01.tig
   ```

5. **自动评测**（半天）
   ```bash
   cd /home/stu/tiger-compiler
   make gradelab2
   ```

---

## 💾 资源下载清单（行动指南）

### 立即行动：

- [ ] **访问上海交大课程网站**
  ```
  https://ipads.se.sjtu.edu.cn/courses/compilers/
  ```
  - [ ] 下载所有Lab的实验文档
  - [ ] 保存课程PPT（如果有）
  - [ ] 阅读FAQ

- [ ] **获取《现代编译原理》**
  - [ ] 方式1：购买纸质书
  - [ ] 方式2：图书馆借阅
  - [ ] 方式3：寻找电子版（仅供预览）

- [ ] **获取《CSAPP》**（推荐购买）
  - [ ] 京东/亚马逊购买
  - [ ] 或者图书馆借阅

- [ ] **准备汇编参考资料**
  - [ ] 收藏在线x86-64手册
  - [ ] 下载AT&T语法速查表

---

## 🔗 重要链接汇总

### 官方资源：

| 资源 | 链接 |
|------|------|
| 上海交大课程主页 | https://ipads.se.sjtu.edu.cn/courses/compilers/ |
| 实验文档 | https://ipads.se.sjtu.edu.cn/courses/compilers/labs.shtml |
| 环境配置 | https://ipads.se.sjtu.edu.cn/courses/compilers/tiger-compiler-environment.html |
| 虎书官网 | https://www.cs.princeton.edu/~appel/modern/ |
| Docker官方 | https://docs.docker.com/ |

### 工具文档：

| 工具 | 文档链接 |
|------|---------|
| flexc++ | https://fbb-git.gitlab.io/flexcpp/manual/flexc++.html |
| bisonc++ | https://fbb-git.gitlab.io/bisoncpp/manual/bisonc++.html |
| CMake | https://cmake.org/documentation/ |
| GDB | https://sourceware.org/gdb/documentation/ |

### 汇编参考：

| 资源 | 链接 |
|------|------|
| Intel手册 | https://www.intel.com/content/www/us/en/developer/articles/technical/intel-sdm.html |
| x86-64 Wiki | https://wiki.osdev.org/X86-64 |
| AT&T语法 | https://en.wikibooks.org/wiki/X86_Assembly/GAS_Syntax |

---

## ❓ 常见问题

### Q1: 我一定要买虎书吗？

**A**: 强烈建议至少借阅或获取电子版。因为：
- Tiger编译器就是实现这本书的内容
- Lab的设计完全基于书中的理论
- 没有书，很难理解为什么这样设计

### Q2: CSDN上的资源可靠吗？

**A**: 
- ⚠️ 参差不齐，需要仔细甄别
- ✅ 优先使用官方资源（上海交大网站）
- ✅ 其次是正版书籍
- ⚠️ CSDN可以作为补充，但不要过度依赖

### Q3: 我的项目是完整的吗？

**A**: 检查方法：
```bash
cd /home/ric/projects/work/hardcore_underlying/tiger-compiler

# 检查关键目录
ls src/straightline/     # Lab 1
ls src/tiger/lex/        # Lab 2
ls src/tiger/parse/      # Lab 3
ls src/tiger/semant/     # Lab 4
ls src/tiger/translate/  # Lab 5
ls src/tiger/codegen/    # Lab 5-part2
ls src/tiger/regalloc/   # Lab 6
ls testdata/             # 测试用例

# 如果都存在，说明项目完整 ✅
```

### Q4: 我需要其他的GitHub项目吗？

**A**: 
- ❌ 不需要！您现在的项目已经是最好的
- ✅ 这是上海交大IPADS实验室的官方项目
- ✅ 质量远超GitHub上的个人项目
- ⚠️ 不要被其他项目分散注意力

---

## 🚀 下一步行动

### 今天就可以开始：

1. **确认环境**（30分钟）
   ```bash
   cd /home/ric/projects/work/hardcore_underlying/tiger-compiler
   cat README.md
   cat Docker使用快速指南.md
   ```

2. **访问课程网站**（30分钟）
   - 浏览 https://ipads.se.sjtu.edu.cn/courses/compilers/
   - 下载Lab文档

3. **配置Docker环境**（30分钟）
   ```bash
   make docker-run
   ```

4. **开始Lab 1**（今天）
   - 阅读实验文档
   - 开始编码

5. **获取虎书**（本周）
   - 购买或借阅
   - 开始阅读相关章节

---

## 📝 总结

### 您需要的资源：

| 资源 | 状态 | 获取方式 |
|------|------|---------|
| Tiger编译器项目 | ✅ 已有 | 本地路径已有 |
| 上海交大课程网站 | 🌐 在线 | 访问官网 |
| 《现代编译原理》 | 📚 需获取 | 购买/借阅 |
| 《CSAPP》 | 📚 推荐 | 购买/借阅 |
| Docker环境 | ✅ 可用 | 已配置 |
| 学习指南文档 | ✅ 已有 | 我已创建 |

### 不需要的资源：

- ❌ CSDN那个链接（不是Tiger编译器）
- ❌ 其他GitHub的Tiger项目（质量不如您现有的）
- ❌ 其他语言的实现（ML、Java版本等）

---

**您已经拥有了学习Tiger编译器所需的核心资源！现在只需要获取理论书籍，就可以开始学习了。** 🎉

---

**文档创建日期**：2025-11-08  
**最后更新**：2025-11-08  
**维护者**：AI Assistant


