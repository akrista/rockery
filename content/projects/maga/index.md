---
title: "Maga: Unified AI Harness Manager"
description: Terminal UI and canonical registry for synchronizing MCP servers and harness plugins across Antigravity, Claude Code, GitHub Copilot, Grok CLI, and OpenCode
date: 2026-10-20
updated: 2026-11-03
tags:
  - projects
  - developer-tools
  - ai-agents
  - rust
  - tui
---

## Overview

**Maga** is a unified, keyboard-first Terminal UI (TUI) and canonical registry built in **Rust** (`2024` edition) to reconcile, probe, edit, toggle, and synchronize global **Model Context Protocol (MCP)** servers and **agentic harness plugins** across **Antigravity (`agy`)**, **Claude Code**, **GitHub Copilot CLI**, **Grok CLI**, and **OpenCode**.

The repository lives at [`github.com/akrista/maga`](https://github.com/akrista/maga) and is bootstrapped across developer environments via [[dotfiles|`.akrista`]].

> [!info] Roadmap
> Skills bucket, per-project deployment, per-harness settings and deterministic secret delivery are designed in [[design-skills-bucket-and-project-scope]].

## Architecture & Tech Stack

```text
         +--------------------------------------------------------------+
         |                     ~/.config/maga/                          |
         |  mcp.toml (Canonical MCPs) . plugins.toml . config.toml (UI) |
         +------------------------------+-------------------------------+
                                        |
               +------------------------+------------------------+
               v                        v                        v
      +-----------------+      +-----------------+      +-----------------+
      |   Antigravity   |      |   Claude Code   |      | GitHub Copilot  |
      | mcp_config.json |      |  ~/.claude.json |      | mcp-config.json |
      | + config.json   |      | + settings.json |      | + config.json   |
      +-----------------+      +-----------------+      +-----------------+
               ^                                                 ^
               +--------------+                   +--------------+
                              v                   v
                     +-----------------+ +-----------------+
                     |    Grok CLI     | |    OpenCode     |
                     |   config.toml   | |  opencode.json  |
                     |  (MCPs+Plugins) | |  (MCPs+Plugins) |
                     +-----------------+ +-----------------+
```

| Layer               | Component                                 | Description                                                                                     |
| :------------------ | :---------------------------------------- | :---------------------------------------------------------------------------------------------- |
| **Language**        | **Rust (2024 Edition)**                   | Zero-dependency standalone binary with `cargo-binstall` support.                                |
| **TUI & Shaders**   | **`ratatui` + `crossterm` + `tachyonfx`** | Responsive master-detail workspace, 3-tier Unicode Braille canvases, and shader transitions.    |
| **Config & Schema** | **`serde` + `serde_json` + `toml`**       | Order-preserving (`preserve_order`) JSON and TOML AST manipulation for lossless round-tripping. |
| **Health Probing**  | **`ureq` + `std::process`**               | Non-blocking 8-second JSON-RPC `initialize` + `tools/list` probes over `stdio` and `http`/SSE.  |
| **Persistence**     | **`tempfile` (`NamedTempFile`)**          | Symlink-safe (`fs::canonicalize`) atomic file replacement with automatic `.bak` backups.        |

## Supported Harnesses

| Harness            | Config Key    | Default MCP Config Path                         | Native Plugin Config & Discovery Paths                                                        | Preserved Harness Metadata                                                                                 |
| :----------------- | :------------ | :---------------------------------------------- | :-------------------------------------------------------------------------------------------- | :--------------------------------------------------------------------------------------------------------- |
| **Antigravity**    | `antigravity` | `~/.gemini/config/mcp_config.json`              | `~/.gemini/config/config.json`, `~/.gemini/config/plugins/*`                                  | Legacy `"serverUrl"` normalization, `"disabled": true`, `"userSettings"`                                   |
| **Claude Code**    | `claude`      | `~/.claude.json` (`"mcpServers"`, `"projects"`) | `~/.claude/settings.json` (`"enabledPlugins"`), `~/.claude/plugins/installed_plugins.json`    | Root & per-env `"enabledMcpServers"` / `"disabledMcpServers"`, `"plugin:*"` entries, OAuth & project state |
| **GitHub Copilot** | `copilot`     | `~/.copilot/mcp-config.json`                    | `~/.copilot/config.json` (`"installedPlugins"`), `~/.copilot/installed-plugins/*`             | `"local"` / `"sse"` transport normalization, per-server `"tools"` & `"timeout"`, `"trustedFolders"`        |
| **Grok CLI**       | `grok`        | `~/.grok/config.toml` (`[mcp_servers.<name>]`)  | `~/.grok/config.toml` (`[plugins].paths` / `disabled`), `~/.grok/installed-plugins/*`         | Non-MCP tables (`[cli]`, `[marketplace]`, `[models]`, `[ui]`), server timeout fields                       |
| **OpenCode**       | `opencode`    | `~/.config/opencode/opencode.json` (`"mcp"`)    | `~/.config/opencode/opencode.json` (`"plugin"` / `"plugins"`), `~/.config/opencode/plugins/*` | `"local"` & `"remote"` transport arrays, `"$schema"`, `"permission"`, `"provider"`, `"oauth"`, `"cwd"`     |

## Key Subsystems

### 1. Three-File Configuration Split (`~/.config/maga/`)

Maga separates portable UI/tool settings from machine-specific runtime state:

- **`config.toml`**: Portable UI theme (`blush`, `indigo`, `elite`), 3-tier mascot preferences, auto-refresh polling (`interval_secs`), and per-harness enable/path overrides (`[tools.<harness>]`). Tracked and symlinked globally via [[dotfiles|`.akrista`]] (`slop/maga/config.toml`).
- **`mcp.toml`**: Canonical registry of `stdio` and `http` MCP servers (`enabled`, `description`, `command`/`args`/`env` or `url`/`headers`). Managed locally per device as it holds environment-specific endpoints and API headers.
- **`plugins.toml`**: Per-harness plugin state ledger. Tracks discovered plugins across all five harnesses and retains disabled OpenCode npm package specifiers so they can be toggled back on without losing version metadata.

### 2. Two-Way Reconciliation & Conflict Resolution

On startup and background disk polling, Maga imports untracked MCP servers from enabled harnesses, normalizes legacy whitespace-containing server names into hyphenated identifiers, and detects definition drift or case-insensitive collisions (such as `"Context7"` vs `"context7"`). Diverging definitions are grouped into numbered variants (`[1]`..`[N]`) inside an interactive conflict resolution modal (`c`) rather than silently overwriting harness files.

### 3. Live MCP Health Probing & Tool Discovery

Pressing `p` (selected server) or `P` (all servers) runs concurrent JSON-RPC `initialize` and `tools/list` handshakes over `stdio` subprocesses or `http`/SSE endpoints within a bounded 8-second timeout, reporting live round-trip latency (`ms`) and scrollable tool definitions (`t`).

### 4. Per-Harness Plugin Management

The **Plugins (`2`)** workspace discovers installed plugins per harness, inspects plugin manifests (`plugin.json`, `.claude-plugin/plugin.json`, `package.json`) to count and list bundled `skills`, `hooks`, and `MCPs`, toggles plugins in their native harness configs, and supports complete native uninstallation (`d`) from disk and registry files.

## Goals

- [x] Select project name (**Maga**) and language (**Rust**)
- [x] Implement canonical TOML registry (`mcp.toml`) and two-way reconciliation across 5 harnesses
- [x] Build interactive Ratatui TUI with 3-tier Unicode Braille mascot and `tachyonfx` shaders
- [x] Add non-blocking JSON-RPC MCP health probing (`stdio` and `http`/SSE)
- [x] Add per-harness plugin discovery, toggling, bundled asset inspection, and native uninstallation (`plugins.toml`)
- [x] Integrate `maga` installation and `slop/maga/config.toml` symlinking into [[dotfiles|`.akrista`]]
- [ ] Evaluate **Harness Base Settings Management** in `maga` so general harness preferences (`theme`, `tui`, `permission`, `userSettings`) remain enforced even when native CLIs overwrite symlinks on disk
- [ ] Verify end-to-end Windows path resolution and parity alongside [[pwsh-pf|PowerShell (`pwsh-pf`)]]

## Progress

### 2026-11-03

- Promoted **Maga** from an initial concept note to a full project hub in Rockery (`v0.1.0` shipped).
- Integrated `maga` into `.akrista`: removed obsolete per-harness MCP `.example` templates (`slop/mcp/servers.json.example`, `slop/agy/mcp_config.json.example`, `slop/claude/.claude.json.example`), stripped `maga`-managed MCP/plugin arrays from base harness templates, and linked `slop/maga/config.toml` to `~/.config/maga/config.toml`.

### 2026-11-01

- Shipped per-harness plugin discovery, toggling, bundled `skills`/`hooks`/`MCPs` inspection, and complete native plugin uninstall (`d`) backed by `~/.config/maga/plugins.toml`.
- Added optional human-readable `description` metadata to canonical MCP server definitions.

### 2026-10-31

- Implemented live JSON-RPC MCP health probing (`p` / `P`) and exposed tool list inspection (`t`) over `stdio` and `http`/SSE transports.
- Added whitespace-free MCP server name normalization and multi-token `/` search qualifiers.

### 2026-10-29

- Initialized the Rust TUI workspace, canonical `mcp.toml` / `config.toml` split, symlink-safe atomic writes, and 5-harness adapter support (**Antigravity**, **Claude Code**, **GitHub Copilot**, **Grok CLI**, **OpenCode**).

## Related

- [[dotfiles]]: Cross-platform developer environment and `slop/` AI agent toolbelt
- [[workspace-standardization]]: Multi-environment workstation and AI-agent standardization
- [[rockery-skills]]: Custom PKB authoring skills managed in `.akrista`
