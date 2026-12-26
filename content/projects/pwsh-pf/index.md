---
title: "pwsh-pf: PowerShell Setup (merged into .akrista)"
description: PowerShell 7 profile and CLI bootstrap that does on Windows what the .akrista dotfiles do on Unix
date: 2026-12-17
updated: 2026-12-26
tags:
  - projects
  - dotfiles
  - tooling
  - windows
  - powershell
---

## Overview

> [!info] Merged on 2026-12-26
> `pwsh-pf` is archived. Its profile and setup script now live in `.akrista` under [`config/pwsh/`](https://github.com/akrista/.akrista/tree/master/config/pwsh), with the git history preserved.

The PowerShell setup is the Windows side of the personal environment. [[dotfiles|`.akrista`]] is now the single repository for every system.

```text
Windows  ->  .akrista/install.ps1  ->  config/pwsh/setup.ps1  (profile, CLI tools, fonts, theme)
Unix     ->  .akrista              (installer, shells, agents, skills)
```

## What it does

- One-line install (`setup.ps1`) from an elevated PowerShell 7: backs up the existing profile, installs the profile, Oh My Posh, zoxide, Terminal-Icons, the CaskaydiaCove Nerd Font and the `lambdageneration` theme.
- Installs CLI tools through Scoop (bat, gsudo, ripgrep, fd, gitui, eza, fzf via PSFzf, yazi).
- The profile never installs or upgrades anything at shell startup; missing optional tools are skipped with a warning.
- Profile is linked (symlink, needs Developer Mode or an elevated shell) to the `.akrista` checkout so `git pull` updates it; the `uak` helper does the pull and re-runs the installer. A copy install refreshes itself from GitHub.
- Personal overrides go in the all-hosts profile (`Edit-Profile`) or `custom.ps1`, never in the repo profile.
- Installs `maga`, `opencode` and `pi` through bun, so it is also where the agent toolbelt arrives on Windows.

## Decisions

- The profile is kept simple and dependency-light: nothing is installed or upgraded at shell startup.
- `mise` is not used on Windows. Runtimes there come from Scoop, `fnm`, `uv`, `bun` and `rustup`. The mise config in `.akrista` is Unix-only by design, not a gap.
- Laravel tooling on Windows is Laravel Herd, which replaces any standalone `laravel-cli` script. See [[laravel-herd]].

## Open

- [ ] Verify end-to-end path resolution for [[maga|Maga]] on Windows (shared with the Maga note).
- [ ] Test whether `varlock` runs cleanly from this profile for MCP launchers ([[varlock]]).

## Related

- [[dotfiles|Akrista Dotfiles & AI Toolbelt]]: the Unix counterpart
- [[nvim|Neovim configuration]]: cloned by `.akrista`
- [[workspace-standardization|Workspace Standardization]]
