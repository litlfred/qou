---
# qou-tbmr
$schema: bean/1.0.0
title: 'Prove the two GGZ obstruction hypotheses in Lean (blocked: Mathlib unimportable)'
status: todo
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-09-06T03:41:38Z
updated_at: 2026-10-04T15:13:32Z
parent: b9cj
---


## Claim reset 2026-10-04

Was in-progress with no bean update since 2026-09-06 and no main commit naming it since 2026-09-20 (owner decision 3). Re-claim with `bun run beans:claim` if you pick it up.

## 2026-12-13 — stale "blocked: Mathlib unimportable"; hypotheses landed (thread "Follow up framed-trace energy results")
Per docs/audits/2026-11-23-backlog-drain-batch6-ledger.md row 12, Item B (the GGZ hypotheses in Lean) landed in PR #6898: `QOU/EightfoldWay/ObstructionClassForcesComplexType.lean` and `ObstructionH2Mathlib.lean` (group-cohomology level, Mathlib `cocycles₂`/`coboundaries₂`). Mathlib is importable now. Not re-verified by compile here (no toolchain run). Remaining open part of #6897 is Item C, `qou-0y6l` (Gröbner/msolve wall), not this bean. Left at todo for the owner to close after a lean-direct check.
