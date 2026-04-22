# Naming Conventions

All McAIos files follow deterministic, sortable naming rules. Consistency here is what makes automation and routing possible.

## File Names

### Notes (all object classes)

```
YYYYMMDDHHM-<class>-<slug>.md
```

| Segment | Rule |
|---------|------|
| `YYYYMMDDHHMM` | 12-digit timestamp at creation (local time, no separators) |
| `<class>` | 3–5 char class code (see table below) |
| `<slug>` | kebab-case title fragment, max 6 tokens |

**Class codes:**

| Class | Code |
|-------|------|
| source | `src` |
| stem | `stm` |
| research | `rsch` |
| draft | `drft` |
| review | `rev` |
| method-card | `mthd` |
| voice-card | `vox` |
| decision-record | `dec` |
| deliverable-record | `dlv` |

**Examples:**
```
202604221430-src-ackerman-politics-of-presence.md
202604221512-stm-sentiment-precedes-persuasion.md
202604221600-drft-consensity-product-brief.md
202604221745-dec-pivot-mvp-to-b2b.md
```

### Event Log Files

```
event-log.jsonl        ← live append file
event-log-seed.jsonl   ← initial seed (static)
```

### Template Files

```
<class>.md   ← no prefix, singular noun
```

### Script Files

```
<verb>-<noun>.ps1   ← PowerShell
<verb>-<noun>.sh    ← Shell
<verb>-<noun>.py    ← Python
```

---

## Folder Names

- Lowercase, kebab-case only.
- Top-level vault folders are numbered with two-digit prefix to enforce sort order.
- Project subfolders match the project slug from the frontmatter `project:` field.

```
00-meta/
01-sources/
02-stems/
03-research/
04-drafts/
05-deliverables/
06-projects/
  consensity/
  fti/
  emba/
  writing/
  real-estate/
  mcmath-solutions/
07-people/
08-concepts/
09-decisions/
10-event-log/
_inbox/
_templates/
_attachments/
_archive/
```

Underscore-prefixed folders (`_inbox`, `_templates`, etc.) sort above numbered folders in Obsidian's file explorer, which is intentional — they are operational folders, not content folders.

---

## Frontmatter IDs

The `id:` field in every note frontmatter uses the same timestamp + class code format as the filename, but without the slug:

```yaml
id: "202604221430-src"
```

This makes IDs stable even if the filename slug changes.

---

## Event Log IDs

```
EVT-YYYYMMDD-NNNN
```

Where `NNNN` is a zero-padded daily sequence number starting at `0001`. If volume exceeds 9999 events per day, extend to `NNNNN`.

---

## Tagging

- Tags in frontmatter are lowercase, kebab-case.
- Domain tags: `politics`, `defense`, `writing`, `ai`, `research`, `operations`
- Project tags match the project folder name exactly: `consensity`, `fti`, `emba`, `writing`, `real-estate`, `mcmath-solutions`
- Status tags are defined per object class in `object-class-reference.md` and should not be invented ad hoc.
