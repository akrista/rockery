---
title: "Maga design: skills bucket, project scope and deterministic secrets"
description: Findings from the 2026-12-17 audit and a phased plan to make Maga own skills inventory, per-project deployment, harness settings and secret delivery for every harness
date: 2026-12-17
updated: 2026-12-17
tags:
  - projects
  - developer-tools
  - ai-agents
  - rust
  - design
---

Parent: [[index|Maga]]. Status: proposal, nothing implemented.

## Goal

1. A **local bucket** of skills (any git source: GitHub, Bitbucket, others) that is **not** enabled globally, so harnesses do not load unused skills into context.
2. **Deploy per project** to every harness the `skills` CLI supports, and **update** when upstream repos change.
3. Maga writes the **settings and MCP files of every harness**, global or per project, deterministically and with no plaintext secrets.
4. All five harnesses (Antigravity, Claude Code, Copilot, Grok, OpenCode), never Claude only.

## What exists today

- Skills: Maga shells out to `bunx skills` (add, remove, list, find). It reads no locks, and its README says it never touches `~/.agents/skills`. No inventory, no update check, no git URLs (only `owner/repo`).
- MCP: global files for all 5 harnesses; per-project only for Claude (`projects.<path>` in `~/.claude.json`).
- Settings: only MCP, plugins and `env`. No permissions, hooks or model.
- Secrets: three delivery modes. Claude gets `${VAR}` plus the value in `settings.json` `env`; OpenCode gets `{file:...}` references; Antigravity, Copilot and Grok get **plaintext literals**.

## Verified facts that shape the design

- The `settings.json` `env` block is **required today**: the 17 variables are not set in the OS environment, so removing the block breaks every database, Jira and ClicData MCP server in Claude Code.
- `skills` CLI 1.11.0: about 80 agents with project and global dirs; symlink to a canonical copy by default, `--copy` optional; accepts any git URL including SSH Bitbucket using the user's own credentials; project `skills-lock.json` records `commit`, `computedHash`, `source`; `check` and `update` detect upstream changes; `list --json` and `add --json` exist, `check` and `update` have no JSON; a Node API exists.
- The CLI has no "available but not enabled" state: every installed skill is linked into the agents. The bucket must be Maga's own registry.
- Per-harness project files: Claude and Copilot read `.mcp.json`; Grok reads `.grok/config.toml` and, at lower priority, `.mcp.json`; OpenCode uses `opencode.json` and `{env:VAR}`/`{file:...}`; Antigravity uses `.agents/mcp_config.json` and has no documented interpolation.
- `${VAR}` works on Claude Code and Grok only. It is not a common denominator.

## Key idea: `maga exec`

Make every MCP entry in every harness config a plain command, `maga exec <server>`, which loads the secrets from the single store and launches the real server. Consequences:

- No secrets in any agent file, global or project, for any harness. Project files become safe to commit.
- No dependence on each harness's interpolation syntax.
- Claude's `settings.json` `env` block is no longer needed, so it can be removed safely.
- Limit: remote HTTP servers with auth headers (ClicData) need a local stdio proxy, or a literal in a gitignored local file.
- Requires `maga` on PATH; must be tested on Windows first.

## Phases

1. **Verify (small)**: Windows global paths for OpenCode, Antigravity and Grok; whether Copilot expands `${VAR}`; whether `maga exec` can proxy HTTP servers. Read `~/.config/maga/.env.local` key names.
2. **Secrets**: implement `maga exec`; switch all harness writers to it; remove literals from Gemini, Copilot and Grok; then remove the Claude `env` block; harden `.env.local` permissions; optional keyring backend after.
3. **Skills bucket**: `skills.toml` registry (name, source, ref, projects deployed to); commands `add`, `deploy <skill> <project> [harnesses]`, `check`, `update`; accept git URLs; delegate all file work to the CLI (keeps the "never touch skill dirs" rule); on Windows track copy-mode deployments so `update` can refresh them.
4. **Project-scope MCP**: a project scope for each adapter writing the files listed above, with a project registry in Maga.
5. **Settings management**: merge (never overwrite) `permissions`, `hooks` and model for harnesses that have them; Claude first. Copilot also reads some `.claude/settings` keys.

## Constraints from the code

- CI runs `cargo fmt --check`, `clippy -D warnings` and tests on Ubuntu and Windows.
- Writes go through `write_atomic_with_backup`, which follows symlinks.
- Maga never touches the user's shell or profile.

## Decisions (2026-12-17)

- The bucket lives in `~/.config/maga/` (`skills.toml`).
- Maga is a general tool for anyone, not an `.akrista` helper: no hardcoded personal repos or paths. What goes in the bucket is each user's choice.
- My own skills stay in `.akrista` (`slop/skills`) as their source of truth; they can be referenced from the bucket like any other git source, but nothing is special-cased.
- **Platforms: Windows and Linux (Debian) at minimum.** Every phase needs tests on both (CI already runs Ubuntu and Windows). Specific risks: `maga exec` process spawning, stdio passthrough and exit codes on Windows; symlinks vs copies on Windows; keyring backends (Credential Manager on Windows, Secret Service on Debian, which needs a D-Bus session and fails over SSH or headless, so a protected-file fallback is mandatory).

## Remote servers with headers (why `maga exec` does not cover everything)

- A **stdio** MCP server is a local process the harness launches from `command` + `args`. If `command` is `maga exec <server>`, Maga sits in the middle and injects the secrets. 15 of the 16 secret-bearing servers here are stdio (databases, Jira).
- A **remote** server (ClicData) is an HTTP URL: the harness connects directly and sends the headers itself. There is no process of ours to intercept, so the API key would have to sit in the harness config.
- Options: (a) `maga exec` runs a small local bridge that speaks stdio to the harness and HTTP to the remote server, adding the header from the store (works for all harnesses, one more moving part); (b) use each harness's interpolation where it exists (not Antigravity or Copilot as far as documented); (c) literal in a gitignored local file.
- Leaning to (a), to verify in phase 1.

## Phase 1 findings (2026-12-17)

- Maga's global paths match the files on disk for all 5 harnesses. Antigravity's CLI state also lives in `~/.gemini/antigravity-cli/` (settings.json); no `hooks.json` was found, so agy hooks are unverified.
- `${VAR}` expansion: Claude and Grok yes; OpenCode uses `{env:VAR}`; Copilot unverified (only a third-party table says yes); Antigravity none documented. This confirms `maga exec` as the common mechanism.
- Write the server `command` as the **absolute path** to the maga binary, not bare `maga` or `cmd /c`: GUI and IDE launches may not inherit the shell PATH. Today `maga` on PATH resolves to a test build under `AppData\Local\Temp\maga_test`; fix PATH before relying on it.
- Remote servers: all five harnesses accept `headers`; none documents a bridge pattern, but a bridge is just a stdio `command`. Rust single-binary candidates for the stdio-to-HTTP bridge: `hyper-mcp-remote` (best fit), `mcp-relay` (header flag, small). Maintenance not checked.
- Managed settings on Windows: Copilot `%ProgramFiles%\GitHubCopilot\managed-settings.json` (registry `HKLM\SOFTWARE\Policies\GitHubCopilot`); Antigravity and Grok undocumented.

## Open questions

- Managed or enterprise settings can override local config; paths for Antigravity, Copilot and Grok are unverified.
