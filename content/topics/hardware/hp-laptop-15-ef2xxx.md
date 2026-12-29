---
title: HP Laptop 15-ef2xxx
date: 2026-12-28
tags:
  - hardware
  - computers
  - laptops
  - windows-systems
  - development-environments
---

The **HP Laptop 15-ef2xxx** is an AMD-based notebook used as a [[Windows]] development machine.

## Specifications

| Component | Detail |
| --------- | ------ |
| Model | HP Laptop 15-ef2xxx (board `887A`) |
| CPU | AMD Ryzen 5 5500U, 6 cores, 12 threads |
| GPU | AMD Radeon Graphics (integrated) |
| RAM | 19 GB usable |
| Internal disk | KIOXIA `KBG40ZNV256G` SSD, 256 GB |
| External disk | Samsung Portable SSD T7, 500 GB |
| Operating system | Windows 11 Pro, build 26300 |

## Development tools

| Area | Tools |
| ---- | ----- |
| Shell | [[PowerShell]] 7.7, WSL |
| Package managers | Scoop, winget |
| Python | uv |
| JavaScript | bun, Node.js |
| Other toolchains | Cargo (Rust), .NET |
| Command line | git, GitHub CLI (`gh`), Azure CLI (`az`), ripgrep (`rg`) |

Docker is not installed.

## Checking the current state

The tool list reflects the date above. These commands show what the machine has now:

```powershell
Get-Command uv, bun, cargo, dotnet
Get-CimInstance Win32_Processor | Select-Object Name, NumberOfCores
```

## Related

- [[redmi-note-13-pro-5g]]: the phone notes in the same category
- [[PowerShell]]: the main shell on this machine
