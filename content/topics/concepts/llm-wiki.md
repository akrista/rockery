---
title: LLM Wiki
date: 2026-12-20
tags:
  - wikis
  - llms
  - knowledge-bases
  - workflows
---

The **LLM Wiki** is a personal knowledge base pattern in which an LLM incrementally builds and maintains a persistent, interlinked collection of Markdown files between a user and raw source documents. Unlike query-time retrieval, knowledge is compiled once during ingestion and kept current as new sources arrive.

## Compilation vs. Query-Time RAG

Traditional RAG pipelines (such as file uploads in chat interfaces) rediscover and re-synthesize knowledge from raw chunks on every query, leaving no durable artifact behind. In an LLM wiki, the agent reads each new source, extracts key claims, updates entity and topic pages, flags contradictions, and maintains cross-references so that synthesis compounds over time.

| Aspect | Query-Time RAG | LLM Wiki |
| ---- | ---- | ---- |
| **Knowledge state** | Ephemeral per query | Persistent and compounding |
| **Cross-references** | Recomputed on demand | Pre-built and maintained |
| **Contradictions** | Discovered ad hoc | Flagged during ingestion |
| **Maintenance owner** | None (static chunks) | LLM agent |

The human curator focuses on sourcing material, directing exploration, and asking questions, while the LLM handles summarizing, filing, cross-referencing, and bookkeeping. In an [[Obsidian]] workflow, the agent edits the Markdown codebase while the user browses links and the graph view.

## Three-Layer Architecture

An LLM wiki separates responsibilities into three layers:

- **Raw sources**: An immutable collection of curated inputs (articles, papers, images, data files). The LLM reads from this layer without modifying it.
- **The wiki**: A directory of LLM-owned Markdown pages (summaries, entity pages, concept pages, comparisons, and overviews). The LLM creates pages, updates them on new ingests, and preserves internal link consistency.
- **The schema**: A configuration document (such as `AGENTS.md` or `CLAUDE.md`) that defines directory structure, naming conventions, frontmatter rules, and workflows for ingestion, querying, and maintenance. Human and agent co-evolve this file as the domain matures.

## Core Operations

### Ingest

A new source is added to the raw collection and processed by the LLM. A typical ingest reads the source, surfaces key takeaways, writes a summary page, updates the catalog index, revises related entity and concept pages (often 10 to 15 files per source), and appends a record to the chronological log. Sources can be ingested interactively one at a time or in batches.

### Query

Questions are answered by searching and reading wiki pages rather than raw documents, producing synthesized responses with citations. Valuable outputs (comparisons, analyses, diagrams, slide decks, or canvases) can be filed back into the wiki as new pages so explorations compound alongside ingested sources.

### Lint

Periodic health checks inspect the wiki for contradictions between pages, stale claims superseded by newer sources, orphan pages with no inbound links, important concepts lacking dedicated pages, missing cross-references, and data gaps that warrant further research.

## Indexing and Logging

Two special files keep the wiki navigable without requiring embedding infrastructure at moderate scale (hundreds of pages):

- **`index.md`**: A content-oriented catalog listing every page with a link, a one-line summary, and optional metadata (such as dates or source counts) grouped by category. The LLM reads this file first during queries and updates it on every ingest.
- **`log.md`**: An append-only chronological record of ingests, queries, and lint passes. Using a consistent heading prefix makes the timeline parseable with standard Unix tools:

```bash
# Inspect the five most recent wiki operations
grep "^## \[" log.md | tail -5
```

```markdown
## [2026-04-02] ingest | Article Title
```

## Tooling and Ecosystem

- **Search**: As a wiki outgrows `index.md`, local markdown search tools such as [qmd](https://github.com/tobi/qmd) provide hybrid BM25, vector search, and LLM re-ranking via CLI or MCP.
- **Web clipping and local assets**: Obsidian Web Clipper converts web articles into Markdown for the raw collection. Binding Obsidian's "Download attachments for current file" command to a fixed folder (such as `raw/assets/`) stores images locally so the LLM can inspect them directly after reading the text.
- **Visualization and presentation**: Obsidian Graph View reveals hub pages and orphans, Dataview queries YAML frontmatter (tags, dates, source counts) into dynamic tables, and Marp renders Markdown slide decks directly from wiki pages.
- **Version control**: Storing the wiki in [[Git]] provides history, branching, and collaboration out of the box.

## Applications

- **Personal knowledge**: Tracking goals, health, journal entries, and podcast notes over time.
- **Deep research**: Synthesizing papers and reports into an evolving thesis across weeks or months.
- **Book companions**: Building interlinked character, theme, and plot wikis chapter by chapter.
- **Team knowledge**: Maintaining internal documentation from meeting transcripts, threads, and project docs.
- **Structured projects**: Competitive analysis, due diligence, trip planning, course notes, and hobby deep-dives.

> Source: [Andrej Karpathy's LLM Wiki gist](https://gist.github.com/karpathy/442a6bf555914893e9891c11519de94f)

## Related

- [[rockery-skills|Rockery skills]]: the skills that let an LLM maintain this vault
- [[rockery-skills|Rockery Skills]]: agent skills used to structure notes in this repository
