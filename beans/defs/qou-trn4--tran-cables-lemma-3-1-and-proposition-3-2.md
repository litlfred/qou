---
# qou-trn4
$schema: bean/1.0.0
title: 'Prove Tran (arXiv:1404.0331) Lemma 3.1 and Proposition 3.2 for the torus-knot coloured Jones function'
status: completed
type: task
priority: normal
tags:
    - lean-formalisation
created_at: 2026-12-22T22:52:14Z
updated_at: 2026-12-23T01:15:00Z
parent: qou-a30t
---

library ids arxiv-1404.0331v1#lemma:3.1 and #proposition:3.2. Plan: Morton's formula for the torus knot as the definition, over a field with a unit t, t^4 != 1; the inhomogeneous recurrence; then both statements as functions on Z.

Claimed by thread "Prove cited information and knot results in Lean".

2026-12-22: Proved: QOU/BraidsAndKnots/TranCables.lean (lemma_3_1, prop_3_2), over any commutative ring with a unit t, from Morton's formula. Standard axioms. Waits for the owner's card.

2026-12-22 23:45Z: proved in full, on branch claude/project-thread-g0novz (c996d334bf). Waits for the owner card posted 23:4xZ.

2026-12-23T01:15:00Z: on main, PR 17803 (merge 3ce8150fb8).
