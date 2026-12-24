---
# qou-dtg7
$schema: bean/1.0.0
title: 'Prove DeTurck-Gluck Theorem 7 on R^3 (Biot-Savart L2 bound), the named Prop DeTurckGluckR3'
status: completed
type: task
priority: normal
tags:
    - lean-formalisation
parent: qou-pcit
created_at: 2026-12-22T19:04:17Z
updated_at: 2026-12-22T21:54:39Z
---

Self-serve pool line "cited-proof DeTurckGluckR3". Schur test for the kernel 1/(4 pi |x-y|^2) with the rearrangement bound.

## Done when

DeTurckGluckR3 is a theorem with the three standard axioms.

Claimed 2026-12-22T19:04:17Z by thread "Prove cited information and knot results in Lean", session https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H

2026-12-22: both clauses for R^3 are proved: `deTurckGluckR3` (|BS V| <= R |V|) and `abs_helicity_le` (|H(V)| <= R |V|^2), standard axioms only. Commit 2c7c1bf5c5 on branch claude/project-thread-g0novz. Waits for the owner's card on the two helicity theorems.

2026-12-22 20:35Z: in PR #17613 (owner approved opening and merging on a card), with the merge steward at head fcadd703c7. All gates pass. Close on merge.

Merged in PR 17613 (2026-12-22 21:48Z).
