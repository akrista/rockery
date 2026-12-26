---
title: Varlock
date: 2026-12-17
tags:
  - tools
  - secrets
  - env
  - security
---

## What it is

Varlock keeps a declarative `.env.schema` in git (names, types, `@sensitive`, `@required`) and resolves the values at run time from a real source. The schema is safe to commit because it holds names and references, never values.

## Usage

```text
varlock load --agent     # validate resolved config, redact @sensitive values
varlock run -- <command> # run a command with the resolved environment
```

- Plugins exist for 1Password, Azure Key Vault, Bitwarden, HashiCorp Vault and AWS; a vault is optional.
- `load --agent` lets an AI agent confirm a setup works without seeing a secret. That is the point: protect the values, not the agent's access to the file.

## Where it fits in my setup

- **Projects** use varlock: schema in the repo, values wherever the developer chooses.
- **Global tools** (MCP servers, harness configs) do not. [[maga|Maga]] owns those secrets (`~/.config/maga/.env.local` and `secrets/`, referenced as `${VAR}`).
- Status on 2026-12-17: binary installed (v1.26.0, via bun), **not configured anywhere**. No `.env.schema` exists in any repo and `~/Projects/varlock-claude` is empty.

## Open

- [ ] Run one real project through `varlock run` and record what breaks.
- [ ] Windows: confirm it works from the [[pwsh-pf|PowerShell profile]] with every MCP launcher in use.
