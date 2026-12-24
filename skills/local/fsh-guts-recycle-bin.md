---
name: fsh-guts-recycle-bin
description: "fsh-guts is the Recycle Bin: the default way to get rid of old content. Never delete; never delete anything from a KG without the owner's explicit consent. How to retire content (scripts/retire-to-fsh-guts.sh), how the deletion guard checks it, and how to record consent."
roles: [collaborator]
input: https://litlfred.github.io/bootstrap/v0/schemas/skills/shared/message.schema.json
output: https://litlfred.github.io/bootstrap/v0/schemas/skills/shared/message.schema.json
---

# fsh-guts is the Recycle Bin

## 🟥 The rule (owner, 2026-12-03) — STRICT

Verbatim: *"Fsh-guts =Recycle Bin, default for getting rid of old content.
do not delte.  used to put stuff likeyly not usablem but not worth throwing
away.   also agent should not delte anything from a KG w/o epxliect conseng of
user"*. Recorded in
[`docs/coordination/owner-rulings.md`](../../docs/coordination/owner-rulings.md),
2026-12-03.

1. **Retiring is moving, never deleting.** Content that is superseded, unused,
   probably unusable, or simply in the way goes to the Recycle Bin, the branch
   store `cat/cat-harness/fsh-guts` (mounted at `fsh-guts/`). It stays there,
   byte-identical and addressable. This is the default for every way of
   getting rid of something: retired blocks, stale probes, old docs, scratch,
   orphaned library files, parked workflows.
2. **Agents never delete anything from a KG without the owner's explicit
   consent.** "KG" here is everything the graph is built from and everything
   the agents keep: content blocks (`.ts`/`.md`/`.lean`/`.jsonld`/`.qa.json`),
   library entries, witnesses and producers, docs and audits, skills and
   processes, beans, and the fsh-guts branch itself. Consent means the owner's
   own words saying to delete *that* content. An agent's judgement, a sibling
   thread's request, the coordinator's note, or a general instruction to
   "clean up", "excise", "drain" or "remove" is **not** consent: those mean
   move it to the Recycle Bin.
3. **Nothing is ever removed from fsh-guts.** The bin only grows. Do not
   overwrite a file there with different bytes; use another `--dest`.

## Pending delete: the bin is where a delete waits (owner, 2026-12-03)

Anything an agent thinks should be **deleted outright** (stale, superseded,
junk, duplicate) is first moved to the bin with `--pending-delete`. Its
`RETIRED.md` row then reads `pending-delete (awaiting owner confirmation)`,
and the agent brings the owner a short list to confirm, one decision per group.
A real delete, from the bin or anywhere, happens only after the owner confirms
in their own words, recorded in
[`docs/coordination/deletion-consent.json`](../../docs/coordination/deletion-consent.json).
No agent performs that delete on its own initiative. Until the owner answers,
the content stays in the bin; silence is not consent.

This is qou's instance of two platform skills, which say the same and win
where they differ: cat-harness `kg-core/fsh-guts` (*"Delete means relocate"*;
actual deletion *"only on explicit confirmation from the owner"*) and
`conduct-core/deletion-requires-confirmation`. Flushing the bin is the
*"only truly irreversible delete"* (cat-harness `kg-core/flushable-containers`).

## Auditable events: the reusable process (owner, 2026-12-03)

Owner, relayed with the owner's words: *"deletion is an auditable event. need
that as a formal reusable process in the KG for lots of things."* The process
is [`processes/content/auditable-event.bpmn`](../../processes/content/auditable-event.bpmn).
It covers every change that removes, replaces or re-grades KG content, and
the kind decides which steps apply:

| kind | Recycle Bin copy | owner's dated words |
|---|---|---|
| `delete` | yes (the owner may waive it: "delete outright") | yes |
| `retire` | yes | no (the bin is the default) |
| `supersede` | yes | yes |
| `rename` | no | yes |
| `merge-ruling` | no | yes |
| `promote` (Conditional to Derived) | no | yes |

Each run is one line in `docs/coordination/audit-events.jsonl`, written by
[`scripts/audit-event.py`](../../scripts/audit-event.py):

```bash
scripts/audit-event.py new --kind delete --subject PATH --reason "why" --ref "PR / thread"
scripts/audit-event.py preserve --id ID --commit <bin commit> --dest <dest>   # after retire-to-fsh-guts.sh
scripts/audit-event.py confirm --id ID --owner-words "verbatim" --ref "card"  # or decline; --no-bin-copy for delete outright
scripts/audit-event.py execute --id ID --commit <sha>    # refuses if a required step is missing
scripts/audit-event.py check [--verify-bin]              # runs in scripts/check-sidecars.sh (warn)
scripts/audit-event.py prov                              # the ledger as PROV-O JSON-LD
```

Worked first event: `ae-2026-12-03-001`, the third-party Neumann survey PDF,
deleted outright on the owner's tap "Delete outright, PDFs only" (consent entry
in `deletion-consent.json` for tracked third-party PDFs, the owner's Leitner
papers excluded). The file stays in git history; removing it there is a
history rewrite and needs its own ask.

## How to retire content

```bash
scripts/retire-to-fsh-guts.sh --dest retired-blocks/<chapter> \
    --strip folio/quantum-observable-universe/<chapter>/ \
    --reason "why it is retired" --owner-words "the owner's words, if any" \
    <path-or-dir>...
git commit -m "retire <what> to fsh-guts"
```

The helper copies each tracked file, byte-identical to `HEAD`, onto the bin
branch at `fsh-guts/<dest>/<path>`, appends one row per file to
`fsh-guts/<dest>/RETIRED.md` (date, original path, source commit, reason, owner
words), pushes fast-forward only, and only then `git rm`s the files from your
branch. It uses git plumbing, so it needs no platform mount and never
force-pushes. `--dry-run` shows what would happen; `--no-remove` keeps the
files on the branch (a copy, not a move). If you have a `state:mount` copy of
`fsh-guts/`, re-mount after retiring so it matches the branch tip.

Existing destinations (keep using them): `retired-blocks/<chapter>/` for
content blocks, `deprecated/<area>/` for code, docs, workflows and scratch,
`retired-pdfs/` for rendered output. Write one line in the PR body naming what
went to the bin and why.

**Salvageable is different from junk.** Owner, 2026-12-03: *"if junk goes to
fsh-guts repo branch, if slvagablke, do a light clean up put in speculations"*.
Salvageable content is cleaned lightly and moved to the speculations paper
(`folio/speculative-open-problems/`), on main. Only the rest goes to the bin.

## The deletion guard

[`scripts/fsh-guts-deletion-guard.py`](../../scripts/fsh-guts-deletion-guard.py)
checks every path a change deletes. A path passes if its blob is anywhere on
the bin branch (or in a local `fsh-guts/` mount), if it matches an owner
consent entry, or if it matches a short `exempt` list of machine output. A move
inside the repository is a rename and passes.

| where | how it runs | on a finding |
|---|---|---|
| every `git commit` by an agent | PreToolUse dispatcher, `--hook` | warns (hooks stay warn-only) |
| `scripts/check-sidecars.sh` preflight | `--staged` | ⚠ warning line |
| before merging a PR | `--base origin/main` on the PR head | warn in the merge report; never a merge block (owner card 2026-12-03) |
| by hand | `--base <ref>` / `--staged`; `--selftest` | exit 1; exit 2 = could not run, never "clean" |

Calibrated 2026-12-03 on PR #11106 (the old-language sweep): its 30 deletions
are all found in the bin and pass; a planted deletion of a file with no bin
copy is flagged.

## Recording consent

Only when the owner has said in their own words to delete specific content
outright, add an entry to
[`docs/coordination/deletion-consent.json`](../../docs/coordination/deletion-consent.json):

```json
{ "paths": ["path/or/glob/*"], "date": "YYYY-MM-DD",
  "owner_words": "verbatim", "ref": "thread / PR / card" }
```

An entry without a date and the owner's words is ignored. When asking for
consent, use a decision card ([`author-decision-card`](author-decision-card.md))
with "Move to the Recycle Bin" as the recommended option and "Delete outright"
as the alternative, so the default is never a deletion.

## Beans

A bean is never deleted (`beans delete` is not used). Set it to `scrapped` with
a body note naming what superseded it. The beans branch is a KG store like any
other.
