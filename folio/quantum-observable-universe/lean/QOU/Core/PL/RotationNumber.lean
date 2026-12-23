/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Core.PL.PlaneCollinear
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Logic.Equiv.Fin.Rotate

/-!
# Rotation numbers of polygonal paths in the plane, over an ordered ring

A polygonal path in the plane turns at each vertex from one edge direction `d` to the next `d'`.
Without angles, the turning is measured by counting directions passed: `pass r d d'` is `1` when
the direction turns counterclockwise from `d` to `d'` (through less than a half turn) across the
reference direction `r`, `-1` when it turns clockwise across `r`, and `0` otherwise. Summed over a
closed path, these count the full turns of the tangent: the rotation number.

* `pass_sub_pass`: for two references `r, r'` with `r'` counterclockwise from `r` by less than a
  half turn, the two counts at one vertex differ by how the vertex enters or leaves the open cone
  between `r` and `r'`;
* `sum_pass_eq`: so around a closed path the count does not depend on the reference direction.

Ring arithmetic and the order only: no division, norm, angle or square root.
No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]

/-- The **signed pass** of the reference direction `r` when a direction turns from `d` to `d'`
through less than a half turn. -/
def pass (r d d' : 𝕜 × 𝕜) : ℤ :=
  if 0 < det2 d d' ∧ 0 < det2 d r ∧ 0 < det2 r d' then 1
  else if det2 d d' < 0 ∧ det2 d r < 0 ∧ det2 r d' < 0 then -1 else 0

/-- `v` lies in the open cone from `r` counterclockwise to `r'`, as `1` or `0`. -/
def inCone (r r' v : 𝕜 × 𝕜) : ℤ := if 0 < det2 r v ∧ 0 < det2 v r' then 1 else 0

omit [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜] in
/-- The three-term (Plücker) identity of plane determinants. -/
lemma det2_plucker (a b c e : 𝕜 × 𝕜) :
    det2 a b * det2 c e = det2 a c * det2 b e - det2 a e * det2 b c := by
  unfold det2; ring

/-- **The count of passes through two references differ by the cone between them**: if `r'` is
counterclockwise from `r` by less than a half turn, and neither `d` nor `d'` is parallel to `r` or
`r'`, then at a vertex turning from `d` to `d'` (not parallel to each other) the passes through `r`
and through `r'` differ by whether `d'` and `d` lie in the cone from `r` to `r'`. -/
theorem pass_sub_pass {r r' d d' : 𝕜 × 𝕜} (hrr : 0 < det2 r r') (hdd : det2 d d' ≠ 0)
    (h1 : det2 d r ≠ 0) (h2 : det2 d r' ≠ 0) (h3 : det2 d' r ≠ 0) (h4 : det2 d' r' ≠ 0) :
    pass r d d' - pass r' d d' = inCone r r' d' - inCone r r' d := by
  have p1 := det2_plucker d d' r r'
  have a1 : det2 r d = -det2 d r := by unfold det2; ring
  have a2 : det2 r' d = -det2 d r' := by unfold det2; ring
  have a3 : det2 r d' = -det2 d' r := by unfold det2; ring
  have a4 : det2 r' d' = -det2 d' r' := by unfold det2; ring
  have a5 : det2 d' d = -det2 d d' := by unfold det2; ring
  have a6 : det2 r' r = -det2 r r' := by unfold det2; ring
  unfold pass inCone
  rw [a1, a2, a3, a4] at *
  clear a1 a2 a3 a4 a5 a6
  generalize det2 d d' = A at *; generalize det2 d r = B at *; generalize det2 d r' = C at *
  generalize det2 d' r = D at *; generalize det2 d' r' = E at *; generalize det2 r r' = F at *
  rcases hdd.lt_or_gt with e0 | e0 <;> rcases h1.lt_or_gt with e1 | e1 <;>
    rcases h2.lt_or_gt with e2 | e2 <;> rcases h3.lt_or_gt with e3 | e3 <;>
    rcases h4.lt_or_gt with e4 | e4 <;>
    simp only [e0, e1, e2, e3, e4, neg_pos, neg_neg, Left.neg_neg_iff, true_and, and_true, and_self,
      not_lt.2 e0.le, not_lt.2 e1.le, not_lt.2 e2.le, not_lt.2 e3.le, not_lt.2 e4.le, false_and, and_false,
      if_true, if_false] <;> first | rfl | (exfalso; nlinarith [p1, e0, e1, e2, e3, e4, hrr]) | norm_num

/-- The **rotation number** of a closed polygonal path with edge directions `d 0, …, d n` (cyclic),
counted through the reference direction `r`. -/
def rotNum (r : 𝕜 × 𝕜) {n : ℕ} (d : Fin (n + 1) → 𝕜 × 𝕜) : ℤ := ∑ i, pass r (d i) (d (finRotate _ i))

/-- **The rotation number does not depend on the reference direction**, for two references less
than a half turn apart, neither parallel to an edge, when no two consecutive edges are parallel. -/
theorem rotNum_eq_of_det_pos {n : ℕ} (d : Fin (n + 1) → 𝕜 × 𝕜) {r r' : 𝕜 × 𝕜} (hrr : 0 < det2 r r')
    (hturn : ∀ i, det2 (d i) (d (finRotate _ i)) ≠ 0) (hr : ∀ i, det2 (d i) r ≠ 0)
    (hr' : ∀ i, det2 (d i) r' ≠ 0) : rotNum r d = rotNum r' d := by
  rw [← sub_eq_zero, rotNum, rotNum, ← Finset.sum_sub_distrib]
  simp only [fun i => pass_sub_pass hrr (hturn i) (hr i) (hr' i) (hr _) (hr' _)]
  rw [Finset.sum_sub_distrib, sub_eq_zero]
  exact Equiv.sum_comp (finRotate _) (fun i => inCone r r' (d i))

end QOU.MathlibExt.PL
