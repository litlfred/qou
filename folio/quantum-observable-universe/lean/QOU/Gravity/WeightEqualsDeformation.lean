/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Algebra.Order.Ring.Rat
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Can the curvature weight be the deformation parameter of the ring?

`ChargeFromDeformation` takes as hypothesis that the weight `1 + c |f|` equals the deformation parameter `q`, a root of `x² - δ x + 1`. This file
records what that hypothesis forces and that uniform charged solutions do not imply it.

* `weight_constant`: if the weight is at least 1 and is at every point a root of `x² - δ x + 1` for one scalar `δ`, then it is constant.
* `curvature_ne_zero_of_chiral`: if `q² ≠ 1`, a point where the weight equals `q` has `f ≠ 0`. So the hypothesis fails wherever `f = 0`.
* `two_weights`: two uniform charged solutions over the rationals, with the same `c` and `T`, have weights `3 / 2` and `2`.
* `coupling_of_general_weight`: for a weight `W (|f|)` with derivative `D` at `x = |f|`, the uniform solution has `κ T D x² = 2`. The coupling
  therefore depends on the function `W` and not only on its value.

No measured value enters.
-/

namespace QOU.Gravity.WeightEqualsDeformation

/-- The trace equation `R = κ D x³` for a general weight, with `R l = 2` and `x l = T`. -/
theorem coupling_of_general_weight {A : Type*} [CommRing A] {κ D R x T l : A} (hR : R * l = 2) (hT : x * l = T) (h : R = κ * D * x ^ 3) :
    κ * T * D * x ^ 2 = 2 := by
  rw [← hT, ← hR, h]
  ring

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- One loop value `δ` leaves room for only one weight that is at least 1. -/
theorem weight_constant {M : Type*} {W : M → K} {δ : K} (h1 : ∀ p, 1 ≤ W p) (h : ∀ p, W p ^ 2 - δ * W p + 1 = 0) (p r : M) : W p = W r := by
  have e : (W p - W r) * (W p * W r - 1) = 0 := by linear_combination W r * h p - W p * h r
  rcases mul_eq_zero.mp e with h0 | h0
  · exact sub_eq_zero.mp h0
  · have hp := h1 p
    have hr := h1 r
    have a : W p ≤ 1 := by nlinarith
    have b : W r ≤ 1 := by nlinarith
    linarith

/-- A braiding with the Hecke relation whose square is not the identity has `q² ≠ 1`. Then the weight equals `q` only where the curvature is non-zero. -/
theorem curvature_ne_zero_of_chiral {c f q : K} (hq : q ^ 2 ≠ 1) (h : 1 + c * |f| = q) : f ≠ 0 := by
  rintro rfl
  exact hq (by rw [← h]; simp)

/-- Two uniform charged solutions with `c = 1` and `T = 1 / 2`: scale 1 has `κ = 16` and weight `3 / 2`, scale `1 / 2` has `κ = 4` and weight `2`. -/
theorem two_weights : ((16 : ℚ) * 1 * (1 / 2) ^ 3 = 2 * 1 ^ 2 ∧ ((3 / 2 : ℚ) - 1) * 1 = 1 * (1 / 2)) ∧
    ((4 : ℚ) * 1 * (1 / 2) ^ 3 = 2 * (1 / 2) ^ 2 ∧ ((2 : ℚ) - 1) * (1 / 2) = 1 * (1 / 2)) := by
  norm_num

end QOU.Gravity.WeightEqualsDeformation
