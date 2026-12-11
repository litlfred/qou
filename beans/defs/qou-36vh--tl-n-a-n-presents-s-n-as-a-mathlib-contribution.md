---
# qou-36vh
$schema: bean/1.0.0
title: 'TL_n: A_n presents S_n as a Mathlib contribution'
status: completed
type: task
tags:
    - reorg-2026-10-04
created_at: 2026-10-04T15:10:24Z
updated_at: 2026-12-07T13:33:48Z
parent: qou-1oif
---

Extracted 2026-10-04 from the prose of session log `qou-0ubf` (work had no bean).

- Round 77 (`lane-e667`): Formalized `qou-36vh`, `qou-3xjy`, `qou-73kb`, `qou-anpu`, `qou-gjnc` in `QOU.Foundations.AdjacentTranspositionCubicRelationInvolutionDimensionSumTransversalStraighteningHookMajorSumConstructiveWitness` with 80-dps `mpmath` 2-commit witness stamp (`c2f43250f36bb1472f334747f1e3f42a638aaf1a` -> `6468c3e40bc53533ddba78077856ee22a25a5470`, `scriptHash=a0c911e409e04bd978c286aa2f965a1d976cceeb8269e851ecc38f2b6e89b43c`) in PR `litlfred/qou#8414` (`status: in-progress`).

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8414, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

## 2026-12-07 — triage (thread "Build the Lean and Mathlib foundations", milestone qou-rtxm)
Measured on main e38f29984 (2026-12-07). Done: HeckeTemperleyLieb/SymmetricCoxeter.lean `permCoxeterSystem n : CoxeterSystem (Aₙ n) (Equiv.Perm (Fin (n+1)))` and the `IsCoxeterGroup` instance. Upstreaming to Mathlib is not tracked here.
