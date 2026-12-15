---
# qou-1ccx
$schema: bean/1.0.0
title: 'GAP (detector): lean-self-assuming-audit.py rule 2 misses the ANONYMOUS instance binder - [C X] + ClassName.field. Successor cause to qou-24m2, which fixed the NAMED [ctx : C] case'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-09-15T06:44:54Z
updated_at: 2026-12-15T11:40:00Z
parent: qou-5vkl
---

## MEASURED 2026-09-15 — three probes, one variable each

Found while running the required self-assuming audit on new work for bean
`qou-h0ou`. This is the SUCCESSOR cause to `qou-24m2`, not a duplicate of it:
`qou-24m2` (fixed 2026-08-22) taught rule 2 to parse `[name : T]` and `{name : T}`
binders and to match a projection APPLICATION. That fix works — probe C below
confirms it live. The residual case is an instance binder with NO NAME AT ALL.

Identical mathematics in all three probes (same class, same conclusion); only the
binder spelling and the projection differ:

| probe | binder | proof term | audit verdict |
|---|---|---|---|
| A | `(ctx : HasClaim X)` round, named | `ctx.claim` | 1 class-field-is-conclusion |
| C | `[ctx : HasClaim X]` instance-implicit, NAMED (the qou-24m2 fix) | `ctx.claim` | 1 class-field-is-conclusion |
| B | `[HasClaim X]` ANONYMOUS | `HasClaim.claim` | **0 candidates** |

Mechanism: with an anonymous binder there is no name to enter the binder map, so
rule 2's `binders.get(bname)` is handed the CLASS name, misses, and `continue`s.
`ClassName.field` is the only way to write the projection when the instance has
no name.

## What it hides, confirmed by hand

`QOU/QuantumObservableUniverse/GaugeTheory.lean`'s whole equation-of-motion
apparatus is spelled that way, so the audit scores 0 candidates on that file:

  variational_einstein    := HasCategoricalEOM.einstein      (:197 vs field :159)
  variational_yang_mills  := HasCategoricalEOM.yang_mills
  variational_transport   := HasCategoricalEOM.transport

Each class field's declared type is character-for-character the theorem's
conclusion — AGENTS.md §3b-cond item 5's vacuous self-assuming projection.
Verified by reading :159 against :197, NOT by the detector.

## Scale — LOWER BOUND, and it is a count of the SHAPE not of defects

A narrow scan (class declared in the same file, binder anonymous, proof term
`ClassName.field`) finds **91 declarations across 2898 .lean files** in the QOU
library. Calibrated against the three probes: flags B, correctly ignores A and C.

🛑 Rule 2 additionally compares the field's declared TYPE against the conclusion,
and a class carrying genuine HYPOTHESES that a theorem composes is legitimate
(`q_bkm_criterion` is the verified exemplar). `qou-qf8t` measured and REFUTED the
tempting shortcut that counting distinct field projections discriminates the two.
The scan makes no type comparison. Read 91 as "candidates the audit cannot even
consider", never as 91 violations.

## Deliberately NOT fixed here

Row 43 of `docs/audits/2026-08-15-detector-blindness-taxonomy.md` records that
fixing this same script's scan scope destroyed 106 of 329 committed
adjudications. Widening rule 2 re-classifies the whole
`docs/audits/lean-vacuity-review-ledger.json` — an owner call, not a side effect
of a branch sent to do something else.

Cross-ref: `qou-24m2` (the named-binder cause, fixed), `qou-sa5c` (adjudication
of the 5 that fix surfaced), `qou-qf8t` (type-equality half, completed),
`qou-h0ou` (the branch this was found on),
`docs/audits/2026-09-15-rank-two-field-space-for-the-variational-derivative.md` §4.


## Round 57 Implementation (PR #8350)
- Implemented on branch `claude/round57-trd0-9nnz-fixes` (commit `35175f892e4827e826a23a3d007073dd800ff733`, https://github.com/litlfred/qou/pull/8350).

## 2026-11-21 (thread: Design the remaining Lean vacuity detectors)

Ported the PR #8350 hunk (anonymous binder keyed by class name, depth-aware := split) onto main in PR #8919 (issue #8918), owner ruling 2026-11-21. Corpus +5 candidates, 0 existing ledger entries moved; the 5 are needs-agent ledger rows under category proof-self-assuming-projection-py. Bean stays open until #8919 merges and the 5 are adjudicated. Follow-up: the TS audit (lean-vacuity-axiom-audit.ts) still skips anonymous binders.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 — TS audit follow-up in PR #14562 (milestone drain, batch D)
The Python rule-2 hunk is on main (PR #8919). PR https://github.com/litlfred/qou/pull/14562 (issue #14561) teaches `folio/pipeline/lean-vacuity-axiom-audit.ts` the same anonymous-binder shape: +3 exempt candidates, adjudicated in the review ledger (GaugeTheory `variational_einstein` and `variational_yang_mills` genuine; `tannaka_krein_isomorphism` advisory). Still open after it merges: the 6 needs-agent rows in category `proof-self-assuming-projection-py`, and restating the two genuine GaugeTheory theorems (a math change; card).

## 2026-12-15 — PR #14562 merged
The TS audit now catches anonymous-binder projections. The bean goes back to todo for what is left: 6 needs-agent ledger rows (proof-self-assuming-projection-py), and restating the two genuine GaugeTheory theorems, which is on batch D card L-A.

## 2026-12-15 batch 1 (owner card "Fix all 30 in batches now")

PR #14575 (issue #14574) removes `variational_einstein`, `variational_yang_mills` and `variational_transport` from Core/GaugeTheory.lean; the equations stay hypotheses of `HasCategoricalEOM`, and `variational_einstein_contracted` rewrites by `HasCategoricalEOM.einstein`. Old file in fsh-guts. The 6 `proof-self-assuming-projection-py` ledger rows (old QuantumObservableUniverse/ path) still need verdicts before this bean closes.

## 2026-12-15 08:40Z ledger verdicts

PR #14586 (issue #14585) gives all six `proof-self-assuming-projection-py` rows a verdict: the three gauge rows and acoustic_horizon_regularity are genuine and resolved (#14575, #14581), tannaka_krein_isomorphism is advisory (an honest conjecture carrier), and qbeta_ck_truncation_canonical_conjecture is absent from the tree. Complete this bean when #14586 merges.

## 2026-12-15 completed

#14586 merged: every proof-self-assuming-projection-py row has a verdict, and the gauge projections were retired in #14575.
