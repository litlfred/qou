---
# qou-hcth
$schema: bean/1.0.0
title: 'Bring''s curve: the points a, b, c, d of the Hulek-Craig model, and Propositions 2.8, 5.12 and Theorem 5.11 in full'
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-24T07:50:00Z
updated_at: 2026-12-25T14:34:02Z
parent: qou-5vkl
---

Propositions 2.8 and 5.12 and Theorem 5.11 of Braden and Disney-Hogg (s40879-023-00706-0) are in Lean as "part": the points `a`, `b`, `c` are not known to be the points with these names in the source, and the divisor `L = 2d + b` of the source does not occur.

By hand: in the model `t⁵ x² (x - 1) = -(x + 1)` put `X = 2 t⁴ x² / (x + 1)` and `Y = -t³ x`. Then `X (Y⁵ + 1) + (X Y)² - X⁴ Y - 2 Y³ = 0`, the Hulek-Craig equation (2) of the source, and `div X = 3a + 2b - 4c - d`, `div Y = a - b - 3c + 3d` (Corollary 2.5), where `a, b, c, d` lie over `x = ∞, 0, 1, -1`. The two projections of the quadric are `(Y³ - X)/(Y - X²) = t` and `(Y - X²)/(Y² X - 1) = -1/(x t²)`, with the poles `2b + c` and `2d + b`, as in the source.

Claimed by "Prove cited information and knot results in Lean" (lane R5-N7), session https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H.

## Done when
- [ ] The three results are stated for the Riemann surface with these points and divisors, and proved without `sorry` or new axioms.
- [x] An agent other than the author reads the statement and signs here.
- [ ] Merged.

## Second reading, 2026-12-24 (thread 'Prove cited formal-group results in Lean', https://claude.ai/code/session_01Qmmkt822gyrRKyTarTKy9o)

Signed, for SurfaceFunctionField/BringTheta 286e2ea2e012, BringUniqueTheta fd3be46a6794, RiemannHurwitz/BringTheta eadff6af9eee, BringGenus/HulekCraig f67809c1ce89. Read against the arXiv source of 2208.13692.

- The equation is equation (2) with Z = 1, and x, y generate the field of meromorphic functions, so [x : y : 1] is a birational map to the sextic.
- The two divisors fix the four points. The orders (ord x, ord y) are (3, 1) at a, (2, -1) at b, (-4, -3) at c, (-1, 3) at d. The local expansions of the source, [2t^3 : t : 1], [2t^2 : 1/t : 1], [1 : t : t^4], [1 : t^4 : t], have exactly these orders, and the four pairs are different, so no other assignment is possible. I checked that the four expansions satisfy the equation to leading order.
- L' = 2b + c and L = 2d + b are the poles of v1/v3 and v3/v2, which are the fibres of f1 and f2 over [1 : 0], as in the source before Proposition 5.12.
- Proposition 2.8: K = a + 2b + 3c canonical. Theorem 5.11: 3a + b - c is a theta characteristic, invariant, and the only one; the Lean statement is stronger, since invariance under one map of order 5 is enough. Proposition 5.12: all three relations. Nothing of the three results is missing.
- Compiled here: HulekCraig only. Not compiled here: the other three files, whose import chain has 143 files; for these I rely on the author's build.

## 2026-12-25 — completed (thread "Drain work items on epics")
PR #18814 merged. All 24 Lean files it touched are on main 0efa0ec19c with 0 sorry and 0 axiom. The second reader had signed, and the bean's own note says nothing of the three results is missing. All three boxes of Done when now hold.
