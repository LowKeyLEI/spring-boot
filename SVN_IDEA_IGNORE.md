# SVN 忽略 IntelliJ IDEA 文件配置说明

## 方法一：使用脚本（推荐）

运行脚本自动配置：
```bash
./setup-svn-ignore-idea.sh
```

## 方法二：手动设置

### 1. 在项目根目录设置忽略规则

```bash
# 设置忽略规则
svn propset svn:ignore ".idea
*.iml
out/
*.iws
*.ipr
.idea_modules/" .
```

### 2. 如果文件已被 SVN 跟踪，需要先删除

```bash
# 从 SVN 中删除但保留本地文件
svn rm --keep-local .idea
svn rm --keep-local *.iml
svn rm --keep-local out/

# 提交更改
svn commit -m "从 SVN 中移除 IDEA 生成的文件"
```

### 3. 查看当前忽略规则

```bash
svn propget svn:ignore .
```

### 4. 添加更多忽略规则（追加模式）

```bash
# 获取当前规则
CURRENT=$(svn propget svn:ignore .)

# 添加新规则
echo -e "$CURRENT\n新的忽略模式" | svn propset svn:ignore -F - .
```

## 需要忽略的 IDEA 文件类型

- `.idea/` - IDEA 配置目录
- `*.iml` - IDEA 模块文件
- `out/` - 编译输出目录
- `*.iws` - IDEA 工作空间文件
- `*.ipr` - IDEA 项目文件
- `.idea_modules/` - IDEA 模块目录

## 全局配置（可选）

如果想在所有 SVN 项目中忽略这些文件，可以编辑 `~/.subversion/config`：

```ini
[miscellany]
global-ignores = *.iml .idea out/ *.iws *.ipr .idea_modules/
```
