# McAIos

**Personal AI operating substrate** for Alexander David McMath.

McAIos is the connective tissue between knowledge capture, synthesis, writing, and decision-making — an opinionated system designed for a high-throughput operator who works across political consulting, venture formation, academic application, and long-form writing.

## What it is

McAIos is not an app. It is a *substrate* — a schema, a routing convention, and a set of object classes that govern how information flows from raw capture to finished output, with AI assistance at each stage.

It consists of:

| Layer | Path | Purpose |
|---|---|---|
| Vault skeleton | `/vault-skeleton/` | Obsidian folder tree; deploy once per machine |
| Templates | `/templates/` | Frontmatter schemas for each note object class |
| Event log | `/event-log/` | Append-only JSONL log of agent-observable actions |
| Scripts | `/scripts/` | Build and maintenance automation |
| Docs | `/docs/` | Naming conventions, object class reference, routing |

## Object Classes

Eight note types form the core schema:

- **Source** — annotated intake of external material (book, article, transcript)
- **Stem** — atomic unit of thought; the fleeting → evergreen pipeline
- **Research** — structured synthesis across multiple sources
- **Draft** — writing in progress with stage and revision tracking
- **Review** — critique or editorial pass on a draft
- **Method Card** — reusable process, framework, or heuristic
- **Voice Card** — captured register, style specimen, or prose model
- **Decision Record** — timestamped record of a significant choice and its rationale
- **Deliverable Record** — completed output with provenance and distribution log

## Routing Convention

```
Inbox → Stem → Research → Draft → Review → Deliverable
              ↘ Decision Record (branch at any stage)
Source ────────────────────↗
```

Full routing logic: `/docs/routing-convention.md`

## Event Log

Every significant agent action (note creation, stage transition, AI assist, decision commit) is appended to the event log as a JSONL record. Schema: `/event-log/event-log-schema.json`.

## Setup

```powershell
# Deploy vault skeleton to a target Obsidian vault
.\scripts\vault-build.ps1 -VaultPath "C:\path\to\your\vault"
```

## Projects

Active projects tracked within the vault:

- `consensity` — AI political martech platform
- `fti` — Shipbuilding workforce development
- `emba` — EMBA application campaign
- `writing` — Manuscript and literary work
- `real-estate` — North Texas acquisition workflow
- `mcmath-solutions` — Consulting practice ops

## Conventions

See `/docs/naming-conventions.md` for file and folder naming rules.
See `/docs/object-class-reference.md` for full field definitions.
