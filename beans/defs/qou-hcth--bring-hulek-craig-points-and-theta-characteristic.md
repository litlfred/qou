---
# qou-hcth
$schema: bean/1.0.0
title: 'Bring''s curve: the points a, b, c, d of the Hulek-Craig model, and Propositions 2.8, 5.12 and Theorem 5.11 in full'
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-24T07:50:00Z
updated_at: 2026-12-24T07:50:00Z
parent: qou-5vkl
---

Propositions 2.8 and 5.12 and Theorem 5.11 of Braden and Disney-Hogg (s40879-023-00706-0) are in Lean as "part": the points `a`, `b`, `c` are not known to be the points with these names in the source, and the divisor `L = 2d + b` of the source does not occur.

By hand: in the model `t⁵ x² (x - 1) = -(x + 1)` put `X = 2 t⁴ x² / (x + 1)` and `Y = -t³ x`. Then `X (Y⁵ + 1) + (X Y)² - X⁴ Y - 2 Y³ = 0`, the Hulek-Craig equation (2) of the source, and `div X = 3a + 2b - 4c - d`, `div Y = a - b - 3c + 3d` (Corollary 2.5), where `a, b, c, d` lie over `x = ∞, 0, 1, -1`. The two projections of the quadric are `(Y³ - X)/(Y - X²) = t` and `(Y - X²)/(Y² X - 1) = -1/(x t²)`, with the poles `2b + c` and `2d + b`, as in the source.

Claimed by "Prove cited information and knot results in Lean" (lane R5-N7), session https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H.

## Done when
- [ ] The three results are stated for the Riemann surface with these points and divisors, and proved without `sorry` or new axioms.
- [ ] An agent other than the author reads the statement and signs here.
- [ ] Merged.
