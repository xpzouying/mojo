# Mojo Notes - zn 命令
# 此文件供参考，install.sh 会自动添加到 ~/.zshrc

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
