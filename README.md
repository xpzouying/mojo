# Mojo Notes

AI-powered note-taking workflow system, driven by Claude Code.

[中文文档](README_CN.md)

## Quick Start

```bash
git clone https://github.com/xpzouying/mojo.git
cd mojo
./install.sh
source ~/.zshrc
```

## Usage

```bash
zn daily Today I learned about Kubernetes HPA
zn todo Submit quarterly report
zn note API design thoughts
zn research kubernetes-autoscaling
zn search kubernetes
zn list
zn remind +3d Review PR
zn commit
```

## What It Does

- Creates `~/mojo-notes/` with organized directories (daily/research/notes)
- Installs Claude Code skill for AI-powered note management
- Adds `zn` command for quick access from terminal

## Directory Structure

```
~/mojo-notes/
├── daily/           # Daily logs (YYYYMM.md)
├── research/        # Research topics
├── notes/           # Personal notes
└── REMINDER.md      # Reminders
```

## Requirements

- [Claude Code](https://claude.ai/code) CLI installed
- zsh shell

## License

MIT
