#!/bin/bash
set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
NOTES_DIR="$(cd "$SCRIPT_DIR/../.." && pwd)"
SKILL_NAME="mojo-notes"

# Write path config
echo "$NOTES_DIR" > "$HOME/.mojo-notes-path"
echo "✓ 笔记路径已写入 ~/.mojo-notes-path"

# Create symlink
mkdir -p "$HOME/.claude/skills"
ln -sfn "$SCRIPT_DIR" "$HOME/.claude/skills/$SKILL_NAME"
echo "✓ 符号链接已创建 ~/.claude/skills/$SKILL_NAME -> $SCRIPT_DIR"

echo ""
echo "安装完成！"
echo "  笔记路径: $NOTES_DIR"
echo "  Skill 路径: ~/.claude/skills/$SKILL_NAME"
echo ""
echo "现在可以在 Claude Code 中使用 /$SKILL_NAME 命令。"
