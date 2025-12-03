#!/bin/bash
# SVN 忽略 IntelliJ IDEA 生成的文件
# 使用方法: ./setup-svn-ignore-idea.sh

# 检查是否在 SVN 工作目录中
if ! svn info . >/dev/null 2>&1; then
    echo "错误: 当前目录不是 SVN 工作目录"
    exit 1
fi

# IDEA 需要忽略的文件和目录模式
IGNORE_PATTERNS=".idea
*.iml
out/
*.iws
*.ipr
.idea_modules/"

# 获取当前目录的 svn:ignore 属性
CURRENT_IGNORE=$(svn propget svn:ignore . 2>/dev/null)

# 合并现有的忽略规则（如果存在）
if [ -n "$CURRENT_IGNORE" ]; then
    # 检查是否已经包含 IDEA 相关规则
    if echo "$CURRENT_IGNORE" | grep -q "\.idea\|\.iml"; then
        echo "提示: 已存在 IDEA 相关的忽略规则"
        echo "当前忽略规则:"
        echo "$CURRENT_IGNORE"
        echo ""
        echo "是否要更新？(y/n)"
        read -r response
        if [ "$response" != "y" ] && [ "$response" != "Y" ]; then
            echo "已取消"
            exit 0
        fi
    fi
    
    # 合并忽略规则
    IGNORE_PATTERNS="$CURRENT_IGNORE"$'\n'"$IGNORE_PATTERNS"
fi

# 设置 svn:ignore 属性
echo "设置 SVN 忽略规则..."
echo "$IGNORE_PATTERNS" | svn propset svn:ignore -F - .

# 提交属性更改（可选，取消注释以自动提交）
# svn commit -m "添加 IDEA 文件到 SVN 忽略列表"

echo ""
echo "完成！已设置以下忽略规则:"
echo "$IGNORE_PATTERNS"
echo ""
echo "注意: 如果这些文件已经被 SVN 跟踪，需要先删除它们:"
echo "  svn rm --keep-local .idea *.iml out/ 等"
echo ""
echo "然后提交更改:"
echo "  svn commit -m '从 SVN 中移除 IDEA 生成的文件'"
