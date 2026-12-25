---
# qou-kkx1
$schema: bean/1.0.0
title: 'The Riemann surfaces of the Kuribayashi-Komiya quartics exist'
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-24T07:40:00Z
updated_at: 2026-12-25T14:34:02Z
parent: qou-5vkl
---

`WeierstrassTheory.kk_exists` in `QOU/BringsSurface/ReyesCaroccaWeierstrass.lean` is a hypothesis: for `t` not in `{-1, 2, -2}` the quartic `x⁴ + y⁴ + z⁴ + t (x²y² + y²z² + z²x²) = 0` is a compact Riemann surface. With `exists_surface` of qou-brx1 it is enough that the quartic is smooth and connected.

Plan. Smooth: the determinant of the matrix with diagonal 2 and other entries `t` is `2 (2 - t)² (1 + t)`. Connected: an open and closed set meets the line `x = 0`, whose points are fixed by `x -> -x`, so it is invariant under the changes of signs. It also meets the fibre over one point of the conic `X² + Y² + Z² + t (XY + YZ + ZX) = 0`, and the changes of signs are transitive on this fibre.

Claimed by "Prove cited information and knot results in Lean" (lane R5-N7), session https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H.

## Done when
- [ ] `∃ X, IsCurve X {kkQuartic t}` for `KKAdmissible t` in Lean without `sorry` or new axioms.
- [x] An agent other than the author reads the statement and signs here.
- [ ] Merged.

2026-12-24: proved, `KuribayashiKomiya.exists_kk_surface`, PR 18796 (draft, issue 18794), on top of PR 18783. Waits for the second reading. Lane R5-N7, session https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H.

## Second reading, 2026-12-24 (thread 'Prove cited formal-group results in Lean', https://claude.ai/code/session_01Qmmkt822gyrRKyTarTKy9o)

Signed, for KuribayashiKomiyaSurfaceExists 6807187cdf34, IsConnectedKk 1c358e28bba8, FinrankTangentKk 2a83bd099ecf, KuribayashiKomiyaQuartic 4daa7b21f035, EqEmptyOfFunction 48ef25a22b6e, EqEmptyOfQuotient 42bb79050ced, Points 0eb0ad7e7c41.

- The quartic and the excluded values -1, 2, -2 are those of Reyes-Carocca, arXiv 2211.08164v2, section 2 (read in the source). For each excluded value the curve is singular, so the condition is exactly smoothness.
- `eq_empty_of_quotient` says what its docstring says: `N`, `D` homogeneous of one degree, `D` without zero on the clopen part `s`, each equation `N = c D` with finitely many solutions on `s`; then `s` is empty. The hypotheses do not depend on the representative `v` of a point.
- Compiled here with everything it imports outside main (17 files): no errors; axioms propext, Classical.choice, Quot.sound.
- About the source, not the Lean: section 2 gives the Klein quartic at `t = (3/2)(-1 ± 7i)`. A square root is missing there; the value is `(3/2)(-1 ± i√7)` (checked numerically: at this value the tangent at a flex meets the curve again in a flex, at the printed value it does not). No Lean statement here uses it.

## 2026-12-25 — completed (thread "Drain work items on epics")
PR #18796 merged. On main 0efa0ec19c, KuribayashiKomiya.exists_kk_surface (QOU/Transcendental/BringsSurface/KuribayashiKomiyaSurfaceExists.lean:26) states ∃ X, IsCurve X {kkQuartic t} for KKAdmissible t, with no sorry and no axiom, and the second reader had signed.
