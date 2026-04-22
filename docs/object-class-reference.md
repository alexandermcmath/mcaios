# Object Class Reference

McAIos recognizes nine note object classes. Every note belongs to exactly one class. Class membership is declared in the `class:` frontmatter field and encoded in the filename.

---

## source

**Purpose:** Annotated intake of external material — books, articles, transcripts, podcasts, legislation, reports.

**Folder:** `01-sources/`

**Status lifecycle:** `unread` → `reading` → `annotated` → `archived`

**Key fields:** `author`, `type`, `url`, `date_published`, `date_ingested`

**Downstream:** Generates `stem` and `research` notes. Referenced by `draft` via `sources:`.

**Rule:** One source note per discrete external document. Do not aggregate multiple articles into one source note.

---

## stem

**Purpose:** Atomic unit of thought. One claim per note. The fleeting-to-evergreen pipeline.

**Folder:** `02-stems/`

**Status lifecycle:** `fleeting` → `developing` → `evergreen` → `archived`

**Key fields:** `sources`, `project`

**Downstream:** Feeds `research` notes. May be directly cited in `draft` notes.

**Rule:** If you cannot write the claim as a single declarative sentence, the note is not ready to be a stem. Split or compress first.

---

## research

**Purpose:** Cross-source synthesis answering a specific research question.

**Folder:** `03-research/`

**Status lifecycle:** `open` → `synthesized` → `archived`

**Key fields:** `sources`, `stems`, `project`

**Downstream:** Feeds `draft` notes. Cited in `deliverable-record` provenance.

**Rule:** Research notes answer one question. If the synthesis spawns a new question, create a new research note — do not expand the original.

---

## draft

**Purpose:** Writing in progress. From zero-draft through to final.

**Folder:** `04-drafts/`

**Status lifecycle:** `zero-draft` → `rough` → `developing` → `polishing` → `final` → `published`

**Key fields:** `form`, `stage`, `word_count`, `target_word_count`, `sources`, `reviews`

**Downstream:** Referenced by `review` and `deliverable-record`.

**Rule:** A draft note is the canonical version of the writing. Do not maintain parallel copies outside the vault. Stage transitions must be logged to the event log.

---

## review

**Purpose:** Critique or editorial pass on a draft.

**Folder:** `03-research/` (co-located with research for discoverability; may be moved to `04-drafts/` by preference)

**Key fields:** `draft_id`, `draft_stage_at_review`, `reviewer`

**Downstream:** Updates `draft.reviews:` frontmatter list.

**Rule:** One review note per pass. A second pass by the same reviewer creates a new review note — it does not overwrite the prior one.

---

## method-card

**Purpose:** Reusable process, framework, or heuristic. The playbook layer.

**Folder:** `08-concepts/` (method cards are a subtype of concept)

**Key fields:** `domain`, `provenance`

**Downstream:** Referenced in `draft` notes and `decision-record` rationale sections.

**Rule:** A method card is stable knowledge. If the method is evolving, keep it as a stem until it stabilizes.

---

## voice-card

**Purpose:** Captured register, style specimen, or prose model. The taste layer.

**Folder:** `08-concepts/`

**Key fields:** `author`, `source`, `register`

**Downstream:** Referenced in `review` notes and `draft` notes as stylistic targets.

**Rule:** Every voice card must contain an actual specimen — a block quote. Analysis without specimen is a stem, not a voice card.

---

## decision-record

**Purpose:** Timestamped record of a significant choice and its rationale.

**Folder:** `09-decisions/`

**Status lifecycle:** `proposed` → `decided` → `superseded` | `reversed`

**Key fields:** `project`, `status`, `supersedes`

**Downstream:** Referenced in project timelines and deliverable provenance.

**Rule:** Decisions are immutable once committed. To reverse or supersede, create a new decision record referencing the old one via `supersedes:`. Never edit a committed decision record's decision or rationale sections.

---

## deliverable-record

**Purpose:** Completed output with provenance and distribution log.

**Folder:** `05-deliverables/`

**Status lifecycle:** `delivered` → `pending` | `published` | `rejected` | `accepted`

**Key fields:** `form`, `draft_id`, `audience`, `channel`, `outcome`

**Downstream:** Terminal node. Referenced by project summaries and post-mortems.

**Rule:** Create a deliverable record at the moment of send/publish/submit — not after the fact. Retroactive records are acceptable but must note the delay.

---

## Summary Table

| Class | Code | Folder | Mutable After Final? |
|-------|------|--------|----------------------|
| source | `src` | `01-sources/` | Yes (annotations) |
| stem | `stm` | `02-stems/` | Yes (until evergreen) |
| research | `rsch` | `03-research/` | Yes (until synthesized) |
| draft | `drft` | `04-drafts/` | Yes (until published) |
| review | `rev` | `03-research/` or `04-drafts/` | No |
| method-card | `mthd` | `08-concepts/` | Yes (living doc) |
| voice-card | `vox` | `08-concepts/` | No (specimen is fixed) |
| decision-record | `dec` | `09-decisions/` | No (after committed) |
| deliverable-record | `dlv` | `05-deliverables/` | Distribution log only |
