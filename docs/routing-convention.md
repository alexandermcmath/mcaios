# Routing Convention

Routing governs how information moves between object classes. Every note has an origin, a destination, and a set of valid transitions. Routing is the discipline that prevents the vault from becoming a pile.

---

## Primary Flow

```
External World
      │
      ▼
  [_inbox/]  ← raw capture, no class assigned
      │
      ├─────────────────────────────────────┐
      │                                     │
      ▼                                     ▼
  [source]                             [stem] ← direct atomic thought
      │
      ├── annotate ──► generate [stem] notes
      │
      └── reference ──► [research] directly

  [stem] ──► synthesize ──► [research]
                                │
                                ▼
                           [draft]
                                │
                    ┌───────────┴───────────┐
                    │                       │
                    ▼                       ▼
               [review]              [decision-record]
                    │                (branch at any stage)
                    ▼
              [draft] (revised)
                    │
                    ▼
           [deliverable-record]
```

---

## Inbox Processing Rules

The `_inbox/` folder is a staging zone only. Notes left in `_inbox/` for more than 72 hours should be triaged at the next review session.

On triage, each inbox item must be:

1. **Assigned a class** and moved to the correct folder, OR
2. **Discarded** if it has no forward path.

An inbox item that cannot be assigned a class is not a note — it is clutter.

---

## Stage Transition Rules

### source

| From | To | Trigger |
|------|----|---------|
| `unread` | `reading` | File opened for annotation |
| `reading` | `annotated` | Key passages and stems generated |
| `annotated` | `archived` | No further stems expected |

### stem

| From | To | Trigger |
|------|----|---------|
| `fleeting` | `developing` | Claim sharpened; at least one support item added |
| `developing` | `evergreen` | Claim is stable; no significant revisions in 14 days |
| `evergreen` | `archived` | Superseded by a stronger stem or research note |

### draft

| From | To | Trigger |
|------|----|---------|
| `zero-draft` | `rough` | Complete pass from intro to close, regardless of quality |
| `rough` | `developing` | Structure and argument are sound; prose needs work |
| `developing` | `polishing` | Argument complete; sentence-level revision pass |
| `polishing` | `final` | No required changes remain; delivery ready |
| `final` | `published` | Sent, submitted, or published |

**Every stage transition must be logged** to the event log with `event: note.stage_transition`.

---

## Decision Branch

A `decision-record` can branch off at any stage of the flow when a significant choice is made. It does not interrupt the main flow.

```
[draft] ──► decision point ──► [decision-record]
               │
               └──► continue draft
```

Decisions should be written at the moment of choice, not reconstructed after the fact.

---

## Feedback Loops

- A `review` note can send a `draft` backward to any prior stage.
- A `research` note that invalidates a `stem` should update that stem's status to `archived` and note the superseding research note.
- A `deliverable-record` that generates a post-mortem insight should feed a new `stem`.

---

## AI Assist Integration

AI assistance is available at any routing stage. When AI is used:

1. Log the event (`ai.assist_requested`, `ai.assist_applied`, or `ai.assist_rejected`).
2. Note the model ID and token counts in the event log entry.
3. Apply the AI output as a human-reviewed edit, not a raw paste.

AI assist does not constitute a stage transition. A draft is not `polishing` because AI touched it — only because a human reviewed it and it meets the polishing criteria.

---

## Archival Rules

- `archived` is a terminal status for most classes. Archived notes are not deleted — they are moved to `_archive/`.
- A note should be archived when it has no remaining forward path and is unlikely to be referenced in active work.
- Decision records are never archived — they are permanent record.
- Deliverable records are never archived — they are permanent record.
