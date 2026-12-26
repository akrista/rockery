---
name: rockery-wiki
description: "Maintain Rockery as an LLM wiki (Karpathy pattern): ingest a source into the vault's interlinked notes, answer questions from the whole vault, lint it. Use whenever the user says \"ingest\", \"add this to the knowledge base\", \"wiki query\", \"what do my notes say about\", \"lint the vault\", \"update the wiki\", or hands over an article, paper, transcript, or notes to be absorbed into long-term knowledge. Do NOT use for daily notes, topics, ideas, projects, or tasks on their own: those have their own skills."
license: MIT
metadata:
  author: Jorge Thomas
---

Rockery has no separate wiki folder. The whole vault (`content/`, public and private) is the knowledge base, and the LLM maintains it. The human curates sources and asks questions.

| Layer     | Where                                                     | Owner |
| --------- | --------------------------------------------------------- | ----- |
| Sources   | `content/private/raw/` (immutable, git-ignored, always)   | Human |
| Knowledge | `content/` notes: topics, projects, ideas, tasks, daily   | Both  |
| Schema    | `AGENTS.md` plus the `rockery-*` skills                   | Human |
| Log       | `content/private/log.md` (append-only, never published)   | LLM   |

Synthesized knowledge uses the normal note types: public pages go in `content/topics/{category}/`, private ones in `content/private/topics/{category}/`. Follow the `rockery-topic` skill for frontmatter and template. There is no index file: Quartz generates navigation and `qmd` answers lookups.

## Requirements

Check a tool only when a step needs it. If it is missing, say which one and how to install it, then stop that step. Never install it yourself.

| Tool       | Used for                 | Install                      |
| ---------- | ------------------------ | ---------------------------- |
| `qmd`      | search (fallback: `rg`)  | `bun add -g @tobilu/qmd`     |
| `defuddle` | clipping web pages       | `bun add -g defuddle`        |
| `pandoc`   | converting docx and html | `scoop` or `brew`: `pandoc`  |
| `rg`       | private-link check       | `scoop` or `brew`: `ripgrep` |

## Hard rules

- Raw sources are read-only. Create `content/private/raw/` on first use, no `.gitkeep`.
- **Public pages never link to, quote, or name anything under `content/private/`**. Private pages may link to public ones.
- Sanitize public pages with placeholders ("Client A", "Program X", "Collaborator A").
- The log is private only; never mention private sources in public files.
- Content in English, folders and filenames lowercase with hyphens.

## Choosing public or private (every ingest)

1. Default to **private** if unsure.
2. Public only if the knowledge is general and contains no company, client, person, or internal project names, credentials, or anything from private notes.
3. One source can feed both: a sanitized public topic and a detailed private one.
4. State the choice before writing.

## Ingest

1. Read the source from `content/private/raw/` (or have the user drop it there). Discuss key takeaways briefly. `defuddle parse <url> --md` clips web pages; `pandoc` converts docx/html.
2. Choose public or private.
3. Find related notes first: `qmd query "<topic>" -c rockery`. Update existing notes before creating new ones (typically touch 5-15).
4. Add or update topic pages with `[[wikilinks]]` on first mention of each entity or concept, and list the origin in a `sources:` property. Note where the new source agrees with or contradicts existing notes (`> [!warning]` for contradictions).
5. Append to `content/private/log.md`: `## [YYYY-MM-DD] ingest | <title>` plus the pages touched.

## Query

1. Search the vault: `qmd query "<question>" -c rockery` (hybrid) or `qmd search` for exact terms. After notes change run `qmd update`, and `qmd embed` after large changes. Fall back to `rg` if qmd is missing.
2. Open the hits with `qmd get` or Read. Notes about current facts (task status, project state) win over older synthesized pages.
3. Answer with `[[citations]]`. Label private-derived facts as such only in private answers.
4. If the answer is reusable, offer to file it as a topic. Never copy a note: link to it and summarize only what it does not already say.

## Lint

Report, then fix with approval, across the whole vault: contradictions, stale claims, broken wikilinks, orphan notes, concepts mentioned without a page, missing cross-links, tasks marked `done` with open boxes, gaps worth a new source. Also run this leak check and fix any hit:

```bash
rg -n "private/|\[\[private" content --glob "!content/private/**" --glob "!content/skills/**" --glob "!content/quartz-docs/**"
```

Append a `lint` entry to `content/private/log.md`.
