---
# qou-q06e
$schema: bean/1.0.0
title: 'FLR 5: round-trip verdict node zod schema + checker (statement + result; sha256 staleness)'
status: completed
type: task
priority: normal
created_at: 2026-11-25T16:33:20Z
updated_at: 2026-12-22T21:30:15Z
parent: qou-d61a
---

## 2026-12-15 re-measure on main 088284e8f4 (T3-honesty drain, manager call; thread 'Pinpoint outstanding decay, binding and mass errors')
Not Lean-measurable. Checked folio-assistant-sci/cat-harness-tools as mounted: no round-trip verdict schema or checker exists yet (only the skill text). Open under epic qou-d61a.

Corpus-wide on that commit (comments stripped, .lake excluded): 0 `axiom` declarations, 0 `sorry` in folio/quantum-observable-universe (real-sorry-scan: 7, all in the FothLeitner2003/Leitner2005 library folios); lean-self-assuming-audit 39 candidates (6 class-field, 1 conjunction, 32 rewrite-by-own-hypotheses); lean-vacuous-theorem-scan 0; lean-vacuous-existential-audit 0.

## 2026-12-20 schema and staleness check up (tooling lane, session https://claude.ai/code/session_01Qmmkt4tjYwXRkDpmxdQaM7)
folio-assistant-sci PR 328 (issue 327): `schemas/literature-verdict.ts` holds the strict Zod schema with the skill's four verdicts, three sha256 hashes, `verdictHash`/`axiomsHash`, and `verdictStaleness`, which says which verdict a changed hash invalidates. 6 tests pass. The gate wiring (Lean computes the signature and axiom hashes) is FLR 6–7. Close this bean when PR 328 merges.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 already built
The verdict node, its hashes and its staleness check are in litlfred/folio-assistant-sci PR 328 (open, waiting for merge). Nothing else to build here; close when that PR merges.

## 2026-12-22 merged
folio-assistant-sci PR 328 merged as a7e7622. qou picks it up with its next re-pin of that layer.
