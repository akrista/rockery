---
title: Development Environment
date: 2026-12-28
tags:
  - development-environments
  - tools
  - dotfiles
---

The **development environment** is the set of tools preferred on Windows and Linux machines, installed mostly by the personal dotfiles.

## Systems

| Area | Windows | Linux |
| ---- | ------- | ----- |
| Shell | [[PowerShell]] 7 | zsh (Debian and Fedora) |
| Multiplexer | zellij | tmux |
| Packages | Scoop, then Chocolatey or winget | distro package manager, then AppImage, Flatpak or Homebrew |
| PHP | Herd | Lerd |
| Containers | none on the main laptop | Podman on desktops, Docker on servers |
| Node versions | nvm (from Herd) | fnm |
| Other versions | vfox (Java) | mise (Go, Ruby) |

## Tools

| Purpose | Choice |
| ------- | ------ |
| Editors | Neovim, Zed |
| Command line | `rg`, `fd`, `fzf`, `bat`, `eza`, `zoxide`, `gh`, `az` |
| Python | uv |
| JavaScript | bun |
| Database clients | DBeaver, Bytebase |
| Browsers | Firefox (personal), Chrome (development tests) |
| Game engines | Bevy, Godot |

## Languages

Work centers on Laravel, Go, Rust, .NET, Python and Docker. Rust is used for robust or complex projects, and Go for small ones that need to ship quickly.

## Related

- [[hp-laptop-15-ef2xxx]]: the Windows development laptop
