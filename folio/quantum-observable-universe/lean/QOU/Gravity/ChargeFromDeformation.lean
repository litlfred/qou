/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity

/-!
# The charge and the coupling when the weight equals a given `q`

`ChargedMatterCoupling` solves uniform charged matter on the three-sphere: `κ c T³ = 2 l²`, with `l` the scale of the contact form and `T / l` the size of
the curvature. The coupling is free there. On these solutions the weight `1 + c T / l` is constant. This file does the algebra when that constant is a given
element `q`, that is `(q - 1) l = c T`.

* `coupling_of_weight_iff`: then `κ T (q - 1)² = 2 c`, and conversely.
* `charge_of_weight`: the norm over the base satisfies `N (q - 1) = P T q (3 q - 1)`, with `P` the full angle.
* `weight_of_unit_scale`: if the contact form has the unit scale `l = c`, then `q = 1 + T`.
* `two_lt_amplitude`: with `c = 1` the amplitude satisfies `a² > 2`, so the state never has norm one for the measure of total mass one.
* `holonomy_forces_one`: if a phase `t` with `2 t` a positive odd integer satisfies `t (q² + 1) = q`, then `q = 1`.

That the weight equals the deformation parameter of the ring is a hypothesis. No measured value enters.
-/

namespace QOU.Gravity.ChargeFromDeformation

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- With the weight equal to `q`, the trace equation holds exactly when `κ T (q - 1)² = 2 c`. -/
theorem coupling_of_weight_iff {κ c T l q : K} (hc : 0 < c) (hT : 0 < T) (hq : (q - 1) * l = c * T) :
    κ * c * T ^ 3 = 2 * l ^ 2 ↔ κ * T * (q - 1) ^ 2 = 2 * c := by
  constructor
  · intro h
    refine mul_right_cancel₀ (mul_pos hc (pow_pos hT 2)).ne' ?_
    linear_combination (q - 1) ^ 2 * h + 2 * ((q - 1) * l + c * T) * hq
  · intro h
    refine mul_right_cancel₀ hc.ne' ?_
    linear_combination l ^ 2 * h - κ * T * ((q - 1) * l + c * T) * hq

/-- The norm over the base, from `ChargedMatterCoupling.charge_relation`, in terms of `q`. -/
theorem charge_of_weight {c T l q P N : K} (hc : 0 < c) (hl : 0 < l) (hq : (q - 1) * l = c * T)
    (h : N * (c * l) = P * (2 * l ^ 2 + 5 * (c * T) * l + 3 * (c * T) ^ 2)) : N * (q - 1) = P * T * (q * (3 * q - 1)) := by
  rw [← hq] at h
  have h1 : N * c = P * l * (q * (3 * q - 1)) := by
    refine mul_right_cancel₀ hl.ne' ?_
    linear_combination h
  refine mul_right_cancel₀ hc.ne' ?_
  linear_combination (q - 1) * h1 + P * (q * (3 * q - 1)) * hq

/-- If the contact form has the unit scale `l = c`, the weight is `1 + T`. -/
theorem weight_of_unit_scale {c T q : K} (hc : 0 < c) (hq : (q - 1) * c = c * T) : q = 1 + T := by
  refine mul_right_cancel₀ hc.ne' ?_
  linear_combination hq

/-- With `c = 1` and `h = 1 - 1 / q`, the squared amplitude exceeds 2. -/
theorem two_lt_amplitude {T l h a : K} (hT : 0 < T) (hl : 0 < l) (hh : h * (l + T) = T)
    (hA : h * a ^ 2 * l ^ 2 = 2 * T * l + 3 * T ^ 2) : 2 < a ^ 2 := by
  have e : a ^ 2 * l ^ 2 = (2 * l + 3 * T) * (l + T) := by
    refine mul_right_cancel₀ hT.ne' ?_
    linear_combination (l + T) * hA - a ^ 2 * l ^ 2 * hh
  refine lt_of_mul_lt_mul_right (a := l ^ 2) ?_ (pow_pos hl 2).le
  rw [e]
  nlinarith [mul_pos hT hl, pow_pos hT 2]

/-- A phase `t` with `2 t = 2 m + 1` equals `1 / (q + 1 / q)` only at `q = 1`. -/
theorem holonomy_forces_one {t q : K} {m : ℕ} (ht : 2 * t = 2 * m + 1) (h : t * (q ^ 2 + 1) = q) : q = 1 := by
  have h1 : (q - 1) ^ 2 + 2 * m * (q ^ 2 + 1) = 0 := by linear_combination 2 * h - (q ^ 2 + 1) * ht
  have h2 : 0 ≤ 2 * (m : K) * (q ^ 2 + 1) := by positivity
  have h3 : (q - 1) ^ 2 = 0 := le_antisymm (by linarith) (sq_nonneg _)
  linear_combination pow_eq_zero_iff (two_ne_zero) |>.mp h3

end QOU.Gravity.ChargeFromDeformation
