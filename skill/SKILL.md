---
name: mojo-notes
description: AI 驱动的笔记工作流系统（daily/research/notes）。通过 /mojo-notes 触发。
argument-hint: [daily|todo|note|research|search|list|remind|commit] [内容]
allowed-tools: Read, Write, Edit, Glob, Grep, Bash(git *), Bash(mkdir *), Bash(ls *), Bash(date *), Bash(gh *)
---

# Mojo Notes - AI 笔记工作流

## 动态上下文

- 笔记根目录：!`cat ~/.config/mojo-notes/path`
- 当前日期：!`date +%Y%m%d`
- 年月：!`date +%Y%m`
- 短日期（YYMMDD）：!`date +%y%m%d`
- 月日（MMDD）：!`date +%m%d`
- 仓库状态：!`cd "$(cat ~/.config/mojo-notes/path)" && git status --short 2>/dev/null || echo "未初始化"`
- 当前分支：!`cd "$(cat ~/.config/mojo-notes/path)" && git branch --show-current 2>/dev/null || echo "unknown"`

## 功能路由

根据 `$ARGUMENTS` 执行对应功能：

### `/mojo-notes daily <内容>` — 记录每日事项

1. 读取笔记根目录下 `daily/YYYYMM.md`（当月文件）
2. 如果文件不存在，创建并写入标题 `# YYYYMM`
3. 查找当日的 `## MMDD` 节
4. 如果当日节不存在，追加 `## MMDD` 节
5. 在当日节下追加 `- [ ] <内容>`

### `/mojo-notes todo <内容>` — 添加待办事项

与 daily 相同，记录到当日节下。

### `/mojo-notes note <想法>` — 记录个人笔记

1. 在笔记根目录下 `notes/` 中创建文件夹：`YYMMDD_<想法英文名>/`
2. 在文件夹中创建 `README.md`，包含标题和摘要

### `/mojo-notes research <主题>` — 创建研究话题

1. 在笔记根目录下 `research/` 中创建文件夹：`YYMMDD_<主题英文名>/`
2. 在文件夹中创建 `README.md`，包含主题概述
3. 提示用户可以开始讨论该主题

### `/mojo-notes search <关键词>` — 搜索笔记

1. 在笔记根目录下递归搜索所有 `.md` 文件中的关键词
2. 按目录分类展示结果（daily/research/notes）
3. 显示匹配的文件路径和上下文

### `/mojo-notes list [daily|research|notes]` — 列出条目

- `list daily`：列出 daily/ 下所有月份文件
- `list research`：列出 research/ 下所有研究主题
- `list notes`：列出 notes/ 下所有笔记
- `list`：显示三个目录的概要统计

### `/mojo-notes remind [add|list|done]` — 管理提醒

操作 `REMINDER.md` 文件。

#### `/mojo-notes remind <日期> <内容>` — 添加提醒

1. 日期格式：`YYYY-MM-DD`、`MM-DD`（当年）、`+3d`（相对）
2. 在 `## 待办提醒` 节下追加条目
3. 按日期升序排列

#### `/mojo-notes remind list` — 列出提醒

分类展示：已过期、今日、未来 7 天、更远

#### `/mojo-notes remind done <序号或关键词>` — 标记完成

将条目从待办移到已完成节

### `/mojo-notes commit` — Git 提交

1. 查看 `git status` 确认变更
2. 创建分支并提交
3. 提示用户 review 后推送

### `/mojo-notes`（无参数）— 帮助

显示可用命令列表和今日记录

## 核心规范

详细规范参考：`${CLAUDE_SKILL_DIR}/references/conventions.md`

### 快速规范

- **daily/**：按 `YYYYMM.md` 组织，每日用 `## MMDD` 分节
- **research/**：文件夹命名 `YYMMDD_<英文主题名>`，必须有 `README.md`
- **notes/**：文件夹命名 `YYMMDD_<英文想法名>`，必须有 `README.md`
- **Git**：分支提交，title 格式 `YYMMDD: <简介>`

## 使用中文

所有输出使用中文，技术术语保持原文。
