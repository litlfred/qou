---
# qou-yoqw
$schema: bean/1.0.0
title: Prove the DPP descent, Bring triangulation and SU(2)-emergence premises
status: completed
type: task
priority: normal
created_at: 2026-12-28T14:27:47Z
updated_at: 2026-12-29T23:26:04Z
parent: qou-5vkl
---

From scripts/lean-external-input-inventory.py on main (2026-12-28), these Prop premises are still open:
- QOU.BraidsAndKnots.M1DescentDPPConvergence.DescentDPPMarginConvergence (ivanov-olshanski2003, johansson2001): 2 users.
- CentralExtension.Cech.TriSurface.BringCurveRealisesTriangulation (broughton1991, edge1978).
- QOU.SU2EmergenceDaggerUnitarity (woronowicz1987).
- QOU.SU2EmergenceVolumeDeterminant (maclane1971).
For each, prove it in Lean and discharge it in its users, or correct or refute the statement.

## 2026-12-28 14:28Z claimed
Claimed by 'Prove volume additivity over blocks' (session_01Qmmkt96R8sZagXRxRgRnJo).



## 2026-12-28 16:03Z: settled on the saved branch claude/bring-triangulation (owner card pending)
- BringCurveRealisesTriangulation is proved: every compact Riemann surface embedded as Bring's curve is homeomorphic to the 24-vertex triangulation.
- The two SU2Emergence classes were empty restatements with no Lean users, and are dropped. The unitarity lemma now holds over any commutative ring with involution.
- DescentDPPMarginConvergence is dropped, because FirstOddMoment.m1_pos proves the positivity for every n ≥ 3.
Anything dropped goes to fsh-guts. All checks pass. Close this bean when the PR merges.



## 2026-12-28 16:45Z
The owner approved it: litlfred/qou#21323 waits for the merge.

## 2026-12-29 status-lag close (qou-y48h)
Closed on verified merge of [PR #21323](https://github.com/litlfred/qou/pull/21323) (merged `2026-12-28T17:00:43Z`, merge commit `4e7746db93dc723bdb71f7d13ad605296f37f5a4`), meeting the bean's recorded `Close this bean when the PR merges` condition. Verified live on `origin/main` @ `34ebbd0a6ca1`: `BringCurveRealisesTriangulation` is replaced by proved modules under `QOU/BringsSurface/CurveTriangulation/` and `QOU/Transcendental/BringsSurface/CurveTriangulation/`, `SU2EmergenceDaggerUnitarity` and `SU2EmergenceVolumeDeterminant` are retired (`QOU.su2_emergence_dagger_unitarity` and `QOU.StandardModel.su2_emergence_volume_determinant_of_preserves`), and `DescentDPPMarginConvergence` is retired.
