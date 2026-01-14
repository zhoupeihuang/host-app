# Git Submodule 操作手册

本文档详细介绍了在本项目中如何管理和操作 Git Submodule（子模块）。

## 1. 基础概念

Git Submodule 允许你将一个 Git 仓库作为另一个 Git 仓库的子目录。它能让你将另一个仓库克隆到自己的项目中，同时保持提交的独立。

在本项目中：
- **主项目 (Host App)**: 包含核心架构和通用配置。
- **子项目 (Sub Apps)**: 独立的业务模块，位于 `src/sub-apps/` 目录下。

## 2. 常用操作指南

### 2.1 克隆包含子模块的项目

当你第一次克隆主项目时，子模块目录默认是空的。你需要初始化并更新它们。

**方法一：克隆时自动初始化（推荐）**
```bash
git clone --recurse-submodules <主项目仓库地址>
```

**方法二：克隆后手动初始化**
如果你已经克隆了项目，但忘记加 `--recurse-submodules` 参数：
```bash
# 初始化子模块配置文件
git submodule init

# 拉取子模块数据
git submodule update
```
或者一步到位：
```bash
git submodule update --init --recursive
```

---

### 2.2 添加新的子模块

如果你需要添加一个新的业务模块（假设远程仓库地址为 `https://github.com/example/new-app.git`）：

```bash
# 语法: git submodule add <仓库地址> <本地路径>
git submodule add https://github.com/example/new-app.git src/sub-apps/new-app
```

执行后，Git 会自动：
1. 将该仓库克隆到 `src/sub-apps/new-app`。
2. 在 `.gitmodules` 文件中添加映射记录。
3. 在 `.git/config` 中注册子模块。

**注意**：添加后需要提交主项目的变更：
```bash
git add .
git commit -m "Add new submodule: new-app"
```

---

### 2.3 更新子模块代码

子模块锁定了特定的 Commit ID。当子模块的远程仓库有更新时，主项目不会自动更新，需要手动操作。

**场景 A：更新所有子模块到最新版本**
```bash
# 将所有子模块更新到远程分支的最新 commit
git submodule update --remote --merge
```

**场景 B：进入特定子模块更新**
```bash
cd src/sub-apps/app-user
git pull origin master
cd ../../../  # 回到主项目根目录
```

**重要**：子模块更新后，主项目的指针会发生变化，需要提交主项目：
```bash
git add src/sub-apps/app-user
git commit -m "Update app-user submodule to latest version"
```

---

### 2.4 在子模块中开发

你可以直接在 `src/sub-apps/xxx` 目录下修改代码。

1. **进入子模块目录**：
   ```bash
   cd src/sub-apps/app-user
   ```

2. **进行修改并提交**：
   ```bash
   # 修改代码...
   git add .
   git commit -m "Fix: 修复了一个登录 bug"
   git push origin master
   ```

3. **回到主项目更新引用**：
   子模块提交并推送后，主项目指向的 Commit ID 还没变。你需要回到主项目根目录提交这个变更。
   ```bash
   cd ../../../
   git add src/sub-apps/app-user
   git commit -m "Ref: 更新子模块引用"
   git push
   ```

---

### 2.5 删除子模块

删除子模块比较繁琐，请严格按照步骤操作：

1. **反注册子模块**：
   ```bash
   git submodule deinit -f src/sub-apps/app-user
   ```

2. **移除 Git 目录**：
   ```bash
   rm -rf .git/modules/src/sub-apps/app-user
   ```

3. **从 Git 中移除文件**：
   ```bash
   git rm -f src/sub-apps/app-user
   ```

4. **提交变更**：
   ```bash
   git commit -m "Remove app-user submodule"
   ```

## 3. 常见问题排查

### Q1: `fatal: transport 'file' not allowed`
**原因**：Git 新版本出于安全考虑，默认禁止 `file://` 协议（本地文件路径作为远程仓库）。
**解决**：
```bash
git config --global protocol.file.allow always
```

### Q2: 子模块状态显示 `HEAD detached at ...`
**原因**：Git Submodule 默认检出的是具体的 Commit ID，而不是分支。
**解决**：
如果你需要在子模块中开发，进入目录后先检出分支：
```bash
cd src/sub-apps/app-user
git checkout master
```

### Q3: 团队成员拉取代码后子模块是空的
**原因**：`git pull` 默认不会自动更新子模块。
**解决**：
每次拉取主项目代码后，养成习惯运行：
```bash
git submodule update --init --recursive
```

## 4. 最佳实践总结

1. **主项目只管引用**：主项目只记录子模块的 Commit ID，不包含子模块的具体代码。
2. **先推子模块，后推主项目**：在子模块修改代码后，**必须先 push 子模块**，然后再提交并 push 主项目。否则其他人拉取主项目时，会因为找不到对应的子模块 commit 而报错。
3. **原子性提交**：尽量不要在一个 commit 中混合主项目的修改和子模块版本的更新，保持历史记录清晰。
