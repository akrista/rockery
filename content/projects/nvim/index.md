---
title: "nvim: Neovim Configuration"
description: Personal Neovim config built on kickstart.nvim, installed by the .akrista dotfiles
date: 2026-12-17
updated: 2026-12-17
tags:
  - projects
  - dotfiles
  - tooling
  - neovim
---

## Overview

[`akrista/nvim`](https://github.com/akrista/nvim) is a fork of kickstart.nvim: small, single-file at its core, documented. Work happens on the `akrista` branch; the local `master` branch is stale (20 commits behind its remote) and unused.

## How it is installed

- The [[dotfiles|`.akrista`]] installer clones this repo (branch `akrista`) to the platform's Neovim config path, on Unix and on Windows (`AppData/Local/nvim`).
- Nothing else consumes it: no [[maga|Maga]] or [[varlock]] involvement.

## Recent changes

- Last edit position is restored on open and `grep` uses ripgrep natively.
- which-key explains built-in commands (`g`, `z`, motions presets).
- Kickstart updated to the latest upstream.

## Notes

- Windows needs the same external tools as Unix (git, make, unzip, gcc, ripgrep, fd, tree-sitter CLI); the [[pwsh-pf|PowerShell setup]] in `.akrista` installs most of them through Scoop.
- tmux used to leak pasted newlines into Neovim as escape sequences; fixed in `.akrista` (extended keys).
