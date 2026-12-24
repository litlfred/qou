---
# qou-gucy
$schema: bean/1.0.0
title: 'Conjecture qou-canonical-action-unique: fix the sense in which S_q is unique up to λ ∈ R×, then prove or refute'
status: completed
type: task
tags:
    - conjecture
    - tracking
created_at: 2026-12-07T23:56:49Z
updated_at: 2026-12-07T23:56:49Z
parent: qou-qx5g
---

Tracks conj:qou-canonical-action-unique (folio/quantum-observable-universe/quantum-observable-universes/qou-canonical-action-unique.ts). The three summands need a joint normalisation (tr(D²) does not scale with ∫_A). Related: qou-nt08. Done when: uniqueness is stated precisely and proved in Lean, or refuted.

## 2026-12-22 claimed
Thread "Work the backlog, lane 1 of 3 (evening)".

### Result
The uniqueness fails: rescaling the Frobenius form by lam scales the coupling only. Exact condition proved in Lean (`QOU.CanonicalAction.proportional_iff`, `not_unique_up_to_scalar`), draft text on local branch wip-cau, patch in /mnt/project-files/backlog-lanes-2026-12-20/lane1-canonical-action.patch. Owner card asks whether to replace the conjecture.

## 2026-12-22 closed
PR #17452 merged 2026-12-22T18:32:59Z (5b031b7d16). The conjecture is replaced by the exact condition. Done.
