---
name: paper-relevance-triage
roles: [collaborator, owner]
description: >
  qou overlay of the folio-assistant-core `paper-relevance-triage` skill:
  review one source document at a time, judge whether it bears on the paper,
  and propose what to do with it. Holds only qou's place in the process, its
  extra Lean step for cited claims, and its scripts. Use for "triage the
  uploads", "is this paper relevant", "what can we use from X".
allowed-tools: Read Write Edit Bash Grep Glob Agent
input: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/target.schema.json
output: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/findings.schema.json
---

# Paper relevance triage (qou overlay)

**Follow the core skill first:**
[`folio-assistant-core/skills/library/cataloguing/paper-relevance-triage.md`](../../folio-assistant-core/skills/library/cataloguing/paper-relevance-triage.md)
(`skill_fetch("paper-relevance-triage")`).
It has the per-document pass, the verdicts, the actions, the ledger row and
the checklist. This file holds only what is qou's; where the two differ on a
qou rule, this file wins.

## In qou

- **Where it sits.** [`paper-importer`](paper-importer.md) turns a paper into
  content blocks and [`document-intake`](document-intake.md) owns extraction.
  [`evidence-gathering-and-provenance`](evidence-gathering-and-provenance.md)
  (`processes/content/evidence-gathering-and-provenance.bpmn`, owner directive
  2026-11-28) governs the search before this skill and the recording of
  sources in `authorNotes` and `cites[]` after it.
- **The ledger from Python** is `scripts/lib/bib_ledger.py`, read-only. An
  optional helper guesses titles before the ledger is seeded:

```bash
python3 scripts/extract-upload-titles.py -o /tmp/matches.json
bun run cat-harness-tools/pipeline/source-ledger-index.ts --write --matches /tmp/matches.json
```

- **Citation status has one more place to look:** a Lean gap may lean on the
  paper.

```bash
grep -rn "Ref: \[<refid>\]" folio/ --include=*.lean
```

- **Every citation links to the claim** in the paper (`block_iri` or
  `claim_id`), never to the bare paper.
- **`lean_status`, `lean_decls`, and `needs_lean_proof`** (for `"math"` claims): indicates whether the math claim is already proved in a sorry-free `.lean` module (`"proved-here"` or `"proved-in-mathlib"`, `needs_lean_proof: false`) or still needs a Lean proof (`"unformalized"`, `"sorry-in-lean"`, or `"doc-cited-in-lean-unlinked-claim"`, `needs_lean_proof: true`). **When QOU **cites** a math claim, escalate it ([`cited-result-escalation`](../../folio-assistant-sci/skills/content/folio-paper-adapter/cited-result-escalation.md), owner 2026-11-28): state it in Lean as a named hypothesis (`class …Hypothesis : Prop`) whose doc comment says `Cited result: <claim_id>` at minimum, then prove it (a theorem with the same link). Never a `sorry`, never an `axiom`. A claim whose `evidence_location` is `elsewhere`/`both` builds on the external result's own node, escalated too. Report the rung of every cited result with `python3 scripts/library-claim-citation-audit.py` (runs the platform Tool `cited-result-audit`).**
- **`aid-proof` targets** are a named `sorry` or proof gap. Before you call
  something a gap, run the [`corpus-grep-checklist`](corpus-grep-checklist.md):
  it may already be closed elsewhere in the tree.
- **A constant that matches one of ours** is a `compute-check`, never a value
  to adopt ([`calibration-and-fitting`](calibration-and-fitting.md)).
- **Beans** name the action and the target:

```bash
beans create "Cite [leitnerpawloski2004] at prop:hecke-pbw: ground-ring generality is unsourced" --type task
```
