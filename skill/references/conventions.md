# 笔记规范

## 目录结构

```
mojo-notes/
├── daily/          # 每日记录
├── research/       # 研究主题
├── notes/          # 个人笔记
└── REMINDER.md     # 提醒事项
```

## daily/ 规范

### 文件命名

按月创建：`YYYYMM.md`（如 `202603.md`）

### 格式模板

```md
# YYYYMM

## MMDD

- [ ] Todo 事项 1
- [ ] Todo 事项 2

## MMDD

- [ ] Todo 事项 1
```

## research/ 规范

### 文件夹命名

格式：`YYMMDD_<主题英文名>`

示例：`260317_kubernetes-hpa`

### README.md 模板

```md
# <主题名称>

## 概述

<简要描述研究目标>

## 内容索引

- [README.md](README.md) - 主题概述
```

## notes/ 规范

### 文件夹命名

格式：`YYMMDD_<想法英文名>`

### README.md 模板

```md
# <想法名称>

## 摘要

<简要描述>

## 内容索引

- [README.md](README.md) - 摘要
```

## REMINDER.md 规范

### 格式

```md
# 提醒

## 待办提醒

- [ ] YYYY-MM-DD - 提醒内容
- [ ] YYYY-MM-DD - 提醒内容

## 已完成

- [x] YYYY-MM-DD - 已完成的提醒
```

## Git 提交规范

### Commit Message 格式

```
YYMMDD: 简要描述

变更的文件或文件夹列表（中文）
```

### 分支策略

- 创建分支提交，不直接在主干提交
- 一个分支一个主题
