---
# qou-kkx1
$schema: bean/1.0.0
title: 'The Riemann surfaces of the Kuribayashi-Komiya quartics exist'
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-24T07:40:00Z
updated_at: 2026-12-24T07:50:00Z
parent: qou-5vkl
---

`WeierstrassTheory.kk_exists` in `QOU/BringsSurface/ReyesCaroccaWeierstrass.lean` is a hypothesis: for `t` not in `{-1, 2, -2}` the quartic `x⁴ + y⁴ + z⁴ + t (x²y² + y²z² + z²x²) = 0` is a compact Riemann surface. With `exists_surface` of qou-brx1 it is enough that the quartic is smooth and connected.

Plan. Smooth: the determinant of the matrix with diagonal 2 and other entries `t` is `2 (2 - t)² (1 + t)`. Connected: an open and closed set meets the line `x = 0`, whose points are fixed by `x -> -x`, so it is invariant under the changes of signs. It also meets the fibre over one point of the conic `X² + Y² + Z² + t (XY + YZ + ZX) = 0`, and the changes of signs are transitive on this fibre.

Claimed by "Prove cited information and knot results in Lean" (lane R5-N7), session https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H.

## Done when
- [ ] `∃ X, IsCurve X {kkQuartic t}` for `KKAdmissible t` in Lean without `sorry` or new axioms.
- [ ] An agent other than the author reads the statement and signs here.
- [ ] Merged.

2026-12-24: proved, `KuribayashiKomiya.exists_kk_surface`, PR 18796 (draft, issue 18794), on top of PR 18783. Waits for the second reading. Lane R5-N7, session https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H.
