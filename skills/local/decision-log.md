---
name: decision-log
description: "qou's use of the cat-harness decision-log skill: every decision (an owner tap, an owner instruction, a gate verdict, an agent's choice inside a grant) becomes a decision-record/1.0.0 file in decisions/records/, open and closed items in one list, viewed at decisions/index.html. Use when a card is answered, a ruling is given, a decision is relayed, a research thread starts, work heads for publication, or a PR enacts a decision."
roles: [reader, collaborator, owner]
input: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/target.schema.json
output: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/change-set.schema.json
---

# Decision log (qou)

The general procedure, lifecycle and record contract are cat-harness's:
skill `decision-log`, process `Process_DecisionLog`, schema
`schemas/skills/decision-log/decision-record.schema.json` (mirrored here at
[`schemas/decision-log/decision-record.schema.json`](../../schemas/decision-log/decision-record.schema.json)).
This page says only what is specific to qou.

| Piece | Path |
|---|---|
| Records, one file each | [`decisions/records/DR-*.json`](../../decisions/records/) |
| Viewer (open / closed, timeline, filters) | [`decisions/index.html`](../../decisions/index.html), reads `decisions/index.json` |
| Validate and rebuild the index | `python3 scripts/decision-log/build_index.py` (`--check` to validate only) |
| Import open PRs as change-set records (and move known ones on when they merge or close) | `python3 scripts/decision-log/import_change_sets.py` |
| Back-fill from the rulings ledger | `python3 scripts/decision-log/backfill_owner_rulings.py` (idempotent; ids pinned in `decisions/backfill-map.json`) |

## When to write a record

- **A decision card is answered** (`author-decision-card`): the card is the
  options and the recommendation; the answer is the record. `authority:
  own-tap`, the card id as a `card` source, every option of the card in
  `options`, the chosen one marked.
- **The owner gives an instruction in words**: `own-words`, the message id as
  a `message` source.
- **A coordinator relays a tap or a message**: the owner is the decider, the
  coordinator a `relayer`. Never `own-tap` without the card id; without it the
  authority is `unrecorded` until the id is found.
- **An agent decides within a grant** (merge grant, standing pick):
  `delegated`, with the grant's record as a `decision` source.
- **A gate decides**: `gate`, with the QA report as a source.

The rulings ledger, `docs/coordination/owner-rulings.md`, stays the verbatim
record for now; each ledger row has one record, and a new ruling gets both, in
the same turn. Re-running the back-fill adds records for new rows and keeps
hand-cleaned ones (those whose history has a `clean` entry).

## The N-table is a milestone of open questions

Each row of the named-choices register (`intro-named-choices.md`) is a record of kind `named-choice` under milestone `qou-nt00` ("N-table to zero"): active rows are open questions (can it be derived, merged or retired?), conventions and retired rows are closed. `scripts/decision-log/import_named_choices.py` reads the register; `render_named_choices.py --check` proves the table regenerates from the records, in the format `named-choices-ratchet.py` parses. Ownership: the named-choices thread owns row content; this skill owns the records, generator and viewer (open `decisions/index.html#ntable`). When the register switches to generated, edit records and run `render_named_choices.py --write`.

**Work items and hierarchy.** Each open row is also a bean (`qou-nq<N>`), nested milestone `qou-nt00` → group epic (`qou-nt02`…`qou-nt14`) → row, with `blocked_by` from its "Rests on" cell (`scripts/decision-log/sync_named_choice_beans.py <beans checkout>`); the record names it as `workItem`. Dependencies live in the beans, nowhere else. `render_named_choices.py --hierarchy` renders the table nested and indented with a Work item column (the ratchet parses it unchanged); the viewer nests the same way when filtered to the milestone.

**Large tables.** Past 19 top-level open questions, a generated table shows the first 19 inline and the rest (with the closed rows) behind "see more" on the website and in an appendix in the PDF (`render_named_choices.py --write` writes the overflow to `appendix-open-questions/`; the ratchet must then read both). The viewer shows 19 at a time.

**Reused viewers.** Every record also carries the `todo/1.0.0` fields (filled by `build_index.py`), and `decisions/` is declared with typology `todo-items`, so the platform's todos state-viewer and boards read the log; the beans viewer shows the work items.

## Pull requests are open questions

Every qou PR is a change-set record (`kind: change-set`): draft = raised, ready for review = recommended, merged = enacted, closed unmerged = withdrawn. The ones that never landed stay in the closed list as provenance of what was tried. A PR body's `Decisions: DR-…` line becomes a `decision` source on its record.

## Cleaned wording

The owner dictates; transcripts carry errors. `title` and `statement` are a
faithful paraphrase with the errors fixed (the project's list of common
transcription slips applies: "scrivener" is Gröbner, "tow" is tau, and so on).
Keep every id. When cleaning a back-filled record by hand, add a history entry
`{"transition": "clean", ...}` so the back-fill leaves it alone.

## Where the log is read

- **A new research thread** reads the records whose topics or effects touch
  its subject before deriving: filter the viewer by topic, read open items
  first, then follow superseded chains.
- **Publication**: before a release of the paper, a decision-chain review lists
  each named choice and convention in the release with the record that decided
  it, and flags any that are superseded or rest on `unrecorded` authority.
- **A PR** that enacts a decision carries a line `Decisions: DR-0123, DR-0456`
  in its body, and the record gains the PR under `effects`.
