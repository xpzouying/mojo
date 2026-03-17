#!/bin/bash
set -e

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Paths
MOJO_NOTES_DIR="$HOME/mojo-notes"
SKILL_NAME="mojo-notes"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "正在安装 Mojo Notes..."
echo ""

# 1. Create ~/mojo-notes/ directory structure
if [ -d "$MOJO_NOTES_DIR" ]; then
    echo -e "${YELLOW}!${NC} 目录 $MOJO_NOTES_DIR 已存在，跳过创建"
else
    mkdir -p "$MOJO_NOTES_DIR"/{daily,research,notes}
    echo -e "${GREEN}✓${NC} 创建目录 $MOJO_NOTES_DIR/"
    echo "  ├── daily/"
    echo "  ├── research/"
    echo "  └── notes/"
fi

# 2. Copy skill to ~/mojo-notes/.claude-skill/mojo-notes/
SKILL_DEST="$MOJO_NOTES_DIR/.claude-skill/$SKILL_NAME"
mkdir -p "$SKILL_DEST/references"
cp "$SCRIPT_DIR/skill/SKILL.md" "$SKILL_DEST/"
cp "$SCRIPT_DIR/skill/install.sh" "$SKILL_DEST/"
chmod +x "$SKILL_DEST/install.sh"
if [ -f "$SCRIPT_DIR/skill/references/conventions.md" ]; then
    cp "$SCRIPT_DIR/skill/references/conventions.md" "$SKILL_DEST/references/"
fi
echo -e "${GREEN}✓${NC} 安装 skill 到 $SKILL_DEST/"

# 3. Write path config
CONFIG_DIR="$HOME/.config/mojo-notes"
mkdir -p "$CONFIG_DIR"
echo "$MOJO_NOTES_DIR" > "$CONFIG_DIR/path"
echo -e "${GREEN}✓${NC} 写入路径配置到 ~/.config/mojo-notes/path"

# 4. Create symlink to ~/.claude/skills/
mkdir -p "$HOME/.claude/skills"
ln -sfn "$SKILL_DEST" "$HOME/.claude/skills/$SKILL_NAME"
echo -e "${GREEN}✓${NC} 注册到 ~/.claude/skills/$SKILL_NAME"

# 5. Add zn command to ~/.zshrc
ZN_MARKER="# >>> mojo-notes zn command >>>"
if grep -q "$ZN_MARKER" "$HOME/.zshrc" 2>/dev/null; then
    echo -e "${YELLOW}!${NC} zn 命令已存在于 ~/.zshrc，跳过"
else
    cat >> "$HOME/.zshrc" << 'EOF'

# >>> mojo-notes zn command >>>
zn() {
    local subcmd=$1
    shift
    local model="haiku"
    [[ "$subcmd" == "research" ]] && model="opus"
    claude -p "使用 /mojo-notes skill 执行: $subcmd $*" --model "$model" --print
}

_zn() {
    _describe 'command' '(
        daily:记录每日事项
        todo:添加待办
        note:记录笔记
        research:创建研究话题
        search:搜索笔记
        list:列出条目
        remind:管理提醒
        commit:Git提交
    )'
}
(( $+functions[compdef] )) && compdef _zn zn || zicompdef _zn zn 2>/dev/null || true
# <<< mojo-notes zn command <<<
EOF
    echo -e "${GREEN}✓${NC} 添加 zn 命令到 ~/.zshrc"
fi

echo ""
echo -e "${GREEN}安装完成！${NC}"
echo ""
echo "运行 source ~/.zshrc 后即可使用："
echo ""
echo "  zn daily 今天的记录"
echo "  zn todo 待办事项"
echo "  zn search 关键词"
echo ""
echo -e "${YELLOW}建议使用 git 管理 ~/mojo-notes/ 目录。${NC}"
