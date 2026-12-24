---
# qou-gwvl
$schema: bean/1.0.0
title: Garoufalidis-Wheeler Theorem 1.4 for |q| > 1 - the cocycles of U and V are equal
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-24T05:13:20Z
updated_at: 2026-12-24T05:13:20Z
parent: qou-5vkl
---

Follow-on of qou-gwlh, found by its second reader. Theorem 1.4 also says that the cocycles of U and V are equal. For |q| < 1 this is on main. For |q| > 1 `modular_both` speaks of U only.

## Plan

1. `gSolLow`, `VLow`, `VLowLocus`: formulas (16), (17) with the conventions of Section 3.2.
2. A series at q with parameters (A; B; t) is, term by term, the series at 1/q with parameters (1/A; 1/B; t prod A/(q prod B)). So each lower solution is an explicit theta quotient times an upper solution at the parameters (-alpha, -beta), nome -tau and z + sum alpha - sum beta - tau.
3. The upper connection formula at those parameters gives U_low = V_low M_low, with M_low explicit.
4. The two families of theta quotients satisfy the modular law with weights -2 (0 for the first column) and 0, so M_low satisfies the law (6) with weights (0, -1, ..., -1) and 0. Checked numerically for r = 3 at 30 digits.
5. The two cocycles agree wherever both sets of series converge.

Claimed by "Prove cited information and knot results in Lean" (lane R5-N7), session https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H.

## Done when
- [ ] A theorem without `sorry` or new axioms: for |q| > 1 the cocycle of V with weight 0 equals the cocycle of U with weights (0, -1, ..., -1), for every gamma.
