# Mojo Notes

AI 驱动的笔记工作流系统，由 Claude Code 提供支持。

## 快速开始

```bash
git clone https://github.com/xpzouying/mojo.git
cd mojo
./install.sh
source ~/.zshrc
```

## 使用方法

```bash
# 记录每日事项
zn daily 今天完成了 API 重构

# 添加待办
zn todo 明天提交季度报告

# 记录笔记
zn note API 设计思考

# 创建研究话题
zn research kubernetes-hpa

# 搜索笔记
zn search kubernetes

# 列出条目
zn list
zn list daily
zn list research

# 添加提醒
zn remind +3d 审核 PR
zn remind 2026-03-20 提交报告

# Git 提交
zn commit
```

## 安装后的目录结构

```
~/mojo-notes/
├── daily/           # 每日记录（按月份 YYYYMM.md 组织）
├── research/        # 研究主题
├── notes/           # 个人笔记
└── REMINDER.md      # 提醒事项
```

## 功能特点

- **命令行快捷方式**：无需进入 Claude Code 交互模式，直接在终端快速记录
- **AI 驱动**：Claude Code 自动理解意图，智能管理笔记
- **结构化存储**：按 daily/research/notes 分类，便于检索
- **Git 友好**：建议使用 git 管理笔记目录

## 命令说明

| 命令 | 说明 |
|------|------|
| `zn daily <内容>` | 记录每日事项 |
| `zn todo <内容>` | 添加待办事项 |
| `zn note <内容>` | 创建个人笔记 |
| `zn research <主题>` | 创建研究话题 |
| `zn search <关键词>` | 搜索笔记 |
| `zn list` | 列出条目 |
| `zn remind <日期> <内容>` | 添加提醒 |
| `zn commit` | Git 提交 |

## 依赖

- [Claude Code](https://claude.ai/code) CLI
- zsh shell

## 许可证

MIT
