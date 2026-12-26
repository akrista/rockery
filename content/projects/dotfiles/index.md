---
title: "Akrista Dotfiles & AI Toolbelt"
description: Complete architecture, cross-platform configuration, and AI agent toolbelt for the .akrista ecosystem
date: 2026-08-19
updated: 2026-11-03
tags:
  - projects
  - dotfiles
  - tooling
  - ai-agents
---

# 🛠️ Akrista Dotfiles & Slop AI Toolbelt

The [`.akrista`](https://github.com/akrista/.akrista) repository is the unified, cross-platform configuration hub powering developer environments across **Debian/Ubuntu/Fedora Linux**, **Android (Termux)**, and **Windows**.

---

## 🏛️ Core Architecture

```text
~/.akrista/
├── config/                      # Traditional tools & shell configurations
│   ├── alacritty/               # Terminal emulator (MesloLGS NF, Monokai Pro / Gruvbox)
│   ├── bash/                    # 1:1 synchronized .bashrc with Zsh
│   ├── containers/              # Podman / OCI containers.conf
│   ├── docker/                  # daemon.json log-rotation and live-restore
│   ├── enhancer-for-youtube/    # Custom browser player settings & theme
│   ├── env/                     # .env.local machine-specific environment overrides
│   ├── environment.d/           # Systemd user environment PATH definitions (10-path.conf)
│   ├── ghostty/                 # Ghostty terminal configuration
│   ├── git/                     # Base .gitconfig + .gitconfig.local
│   ├── mise/                    # Mise polyglot tool version manager config.toml
│   ├── omp/                     # Oh My Posh lambdageneration theme
│   ├── oxker/                   # Docker/Podman TUI container manager
│   ├── safing/                  # Safing Portmaster configuration
│   ├── sqlite/                  # .sqliterc prompt & column formatting
│   ├── ssh/                     # Modular OpenSSH Include configuration + config.local
│   ├── sshd/                    # 99-hardening.conf server daemon security
│   ├── termux/                  # Android Termux customizations
│   ├── tmux/                    # .tmux.conf + tpack (TPM-compatible) plugins
│   ├── zed/                     # Zed Editor settings.json template & keymap.json
│   ├── zellij/                  # Zellij terminal workspace multiplexer
│   └── zsh/                     # .zshrc, .zshenv, aliases, prompt, functions (uak)
├── slop/                        # Dedicated AI Agent Toolbelt & Skills Hub
│   ├── agy/                     # Antigravity CLI configuration (config.json, hooks.json)
│   ├── claude/                  # Claude Code base settings (settings.json + settings.json.example)
│   ├── guidelines/
│   │   └── AGENTS.md            # Single global guideline file, symlinked into every tool
│   ├── maga/                    # Maga TUI general configuration (config.toml -> ~/.config/maga/config.toml)
│   ├── opencode/                # OpenCode base configuration (opencode.json, tui.json, themes/)
│   ├── skills/                  # Handmade custom skills, one flat folder per skill (Tracked in Git)
│   └── skills-lock.json         # Skills lockfile for custom and community skills
└── install.ps1                  # Polyglot Bash/PowerShell cross-platform automated installer
```

---

## Separation of Duties: `.akrista` vs. `maga`

To avoid conflicts between static dotfile templates and live agent state, responsibilities are cleanly split between **`.akrista`** and **[[maga|Maga]]**:

1. **Base Environment & Guidelines (`.akrista`)**:
   - Bootstraps system packages, runtimes (`bun`, `fnm`, `uv`, `mise`, `rustup`), shells (`zsh`, `bash`, PowerShell on Windows), and CLI coding agents (**Antigravity**, **Claude Code**, **GitHub Copilot CLI**, **Grok CLI**, **OpenCode**, **Pi**, and **Maga**).
   - Tracks clean `.example` templates for base harness settings (`slop/claude/settings.json.example`, `slop/opencode/opencode.json.example`, `slop/agy/config.json.example`, `slop/agy/hooks.json.example`) and links `slop/maga/config.toml` to `~/.config/maga/config.toml`.
   - Symlinks `slop/guidelines/AGENTS.md` into every harness's global instruction path (`~/.claude/CLAUDE.md`, `~/.copilot/copilot-instructions.md`, `~/.config/opencode/AGENTS.md`, `~/.gemini/GEMINI.md`, `~/.pi/agent/AGENTS.md`).
2. **MCP Servers & Harness Plugins (`maga`)**:
   - **[[maga|Maga]]** is the sole owner of global MCP server definitions (`~/.config/maga/mcp.toml`) and per-harness plugin states (`~/.config/maga/plugins.toml`), synchronizing them directly into `~/.claude.json`, `~/.gemini/config/mcp_config.json`, `~/.copilot/mcp-config.json`, `~/.grok/config.toml`, and `~/.config/opencode/opencode.json`.

---

## 🪟 Platform Split

- **Unix (Linux now, macOS later)**: `.akrista` does everything: installer, shells, agents, skills.
- **Windows**: `install.ps1` runs [[pwsh-pf|`config/pwsh/setup.ps1`]] (profile, CLI tools, fonts, theme), then links shared config and the agent toolbelt. `mise` is Unix-only by design.
- **Laravel local dev**: [[laravel-herd|Herd]] on Windows, [[lerd|Lerd]] on Linux. The old `laravel-cli` shell hook is retired; the leftover `source` lines in `.zshrc`/`.bashrc` still need removing.
- [[nvim|Neovim]] is cloned by the installer on both.

---

## 🧠 Agent Skills Architecture

Every skill—custom or community—uses the [`skills`](https://skills.sh) CLI and `slop/skills-lock.json`:

- **Custom Skills (`slop/skills/<skill-name>/`)**: Hand-authored operational workflows tracked directly in Git as flat `SKILL.md` directories (such as [[rockery-skills|Rockery PKB Skills]], `masonite-best-practices`, `tsql-development`, `tiger-style`) and registered in `slop/skills-lock.json` under `source: "Akrista/.akrista"`.
- **Community Skills**: Third-party skills locked in `slop/skills-lock.json` (symlinked from `~/skills-lock.json`).
- **Universal Deployment**: `install.ps1` runs `bunx skills experimental_install` to restore all locked skills into `~/.agents/skills/` (and symlinks them into `~/.gemini/config/skills/` and `~/.claude/skills/`).

---

## 🔗 Related Notes

- [[maga|Maga: Unified AI Harness Manager]]: Rust TUI managing global MCPs and harness plugins
- [[workspace-standardization|Workspace Standardization]]: Multi-device and server standardization roadmap
- [[daily/2026/08/2026-08-19-dotfiles-modernization-and-slop|2026-08-19; Overhaul of Dotfiles & Slop AI Toolbelt]]
