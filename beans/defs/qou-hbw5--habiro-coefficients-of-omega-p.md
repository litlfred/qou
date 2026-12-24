---
# qou-hbw5
$schema: bean/1.0.0
title: 'Prove Habiro''s multi-sum formula for the coefficients of omega_p (Masbaum, Theorem 4.5)'
status: completed
type: task
priority: normal
tags:
    - lean-formalisation
created_at: 2026-12-22T22:52:14Z
updated_at: 2026-12-23T01:15:00Z
parent: qou-a30t
---

library ids agt-v3-n1-p17-p#theorem:4.5 and its duplicate 0306345v1#theorem:4.5. Plan: start from the closed formula (35) and iterate the Bailey step in p.

Claimed by thread "Prove cited information and knot results in Lean".

2026-12-22: Proved: QCalculus/MasbaumHabiroFormula.lean (habiro_theorem_4_5), over any commutative ring in which a and the brackets are units. Standard axioms. Waits for the owner's card.

2026-12-22 23:45Z: proved in full, on branch claude/project-thread-g0novz (c996d334bf). Waits for the owner card posted 23:4xZ.

2026-12-23T01:15:00Z: on main, PR 17803 (merge 3ce8150fb8).
