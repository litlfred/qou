/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity

/-!
# Charged matter and the gravitational coupling in contact dimension 3

With a charge density `ρ` along the Reeb field the equation of the connection reads `f (2 + 3 c |f|) = ρ` (see `VacuumCouplingDropsOut`). This file
does the algebra for the two matter terms the paper offers. The reductions to these equations are geometric input and are not proved here.

* `state_vanishes`: for the state coupling of the categorical action, `D ψ = 0` forces `f |ψ|² = 0`; with `ρ` a non-zero multiple of `|ψ|²`,
  the state is zero.
* `uniform_solution_iff`: for uniform fields on the three-sphere with Reeb scale `l`, `R = 2 / l`, `|f| = T / l` and charge density `h a²`, the two
  equations hold exactly when `κ c T³ = 2 l²` and `h a² l² = 2 T l + 3 c T²`. So the scale `l` is free and `κ / c` moves with it.
* `charge_relation`, `charge_lower_bound`: with the paper's `h = 1 - 1 / (1 + c |f|)`, that is `h (l + c T) = c T`, the norm `N` over the base satisfies
  `N c l = P (2 l² + 5 c T l + 3 c² T²)`, and so `(N - 5 T P)² ≥ 24 (T P)²` with `N > 5 T P`. Here `P` is the full angle.
* `one_lt_of_unit_charge_base`, `one_lt_of_unit_charge_total`: a state of norm one, over the base or (for `c = 1`) over the total space, needs `h > 1`.

No measured value enters.
-/

namespace QOU.Gravity.ChargedMatterCoupling

/-- With `n = |ψ|²`: a state with `f n = 0` whose charge density is `w n`, `w ≠ 0`, vanishes. -/
theorem state_vanishes {K : Type*} [CommRing K] [IsDomain K] [LinearOrder K] {c f w n : K} (hw : w ≠ 0) (hD : f * n = 0)
    (hA : f * (2 + 3 * c * |f|) = w * n) : n = 0 := by
  rcases mul_eq_zero.mp hD with hf | hn
  · rw [hf, zero_mul] at hA
    exact (mul_eq_zero.mp hA.symm).resolve_left hw
  · exact hn

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Uniform charged fields on the three-sphere: the trace equation and the equation of the connection, solved for `κ` and for the amplitude `a²`. -/
theorem uniform_solution_iff {κ c T l h a : K} (hl : 0 < l) :
    (2 / l = κ * c * (T / l) ^ 3 ∧ T / l * (2 + 3 * c * (T / l)) = h * a ^ 2) ↔
      (κ * c * T ^ 3 = 2 * l ^ 2 ∧ h * a ^ 2 * l ^ 2 = 2 * T * l + 3 * c * T ^ 2) := by
  have h0 := hl.ne'
  have e1 : κ * c * (T / l) ^ 3 = κ * c * T ^ 3 / l ^ 3 := by ring
  have e2 : T / l * (2 + 3 * c * (T / l)) = (2 * T * l + 3 * c * T ^ 2) / l ^ 2 := by field_simp
  rw [e1, e2, div_eq_div_iff h0 (pow_ne_zero 3 h0), div_eq_iff (pow_ne_zero 2 h0)]
  refine and_congr ⟨fun h => ?_, fun h => ?_⟩ eq_comm
  · exact mul_right_cancel₀ h0 (by linear_combination -h)
  · linear_combination -l * h

/-- The norm `N = P l a²` over the base when `h = 1 - 1 / (1 + c T / l)`. -/
theorem charge_relation {c T l h a P N : K} (hT : 0 < T) (hh : h * (l + c * T) = c * T)
    (hA : h * a ^ 2 * l ^ 2 = 2 * T * l + 3 * c * T ^ 2) (hN : N = P * l * a ^ 2) :
    N * (c * l) = P * (2 * l ^ 2 + 5 * (c * T) * l + 3 * (c * T) ^ 2) := by
  refine mul_right_cancel₀ hT.ne' ?_
  rw [hN]
  linear_combination P * (l + c * T) * hA - P * l ^ 2 * a ^ 2 * hh

/-- The norm over the base is bounded below, `N ≥ (5 + 2 √6) T P`, written without the square root. -/
theorem charge_lower_bound {c T l P N : K} (hc : 0 < c) (hT : 0 < T) (hl : 0 < l) (hP : 0 < P)
    (h : N * (c * l) = P * (2 * l ^ 2 + 5 * (c * T) * l + 3 * (c * T) ^ 2)) :
    5 * T * P < N ∧ 24 * (T * P) ^ 2 ≤ (N - 5 * T * P) ^ 2 := by
  have hcl : 0 < c * l := mul_pos hc hl
  have e : (N - 5 * T * P) * (c * l) = P * (2 * l ^ 2 + 3 * (c * T) ^ 2) := by linear_combination h
  constructor
  · have : 0 < (N - 5 * T * P) * (c * l) := by rw [e]; positivity
    linarith [pos_of_mul_pos_left this hcl.le]
  · refine le_of_mul_le_mul_right ?_ (pow_pos hcl 2)
    have e2 : (N - 5 * T * P) ^ 2 * (c * l) ^ 2 = (P * (2 * l ^ 2 + 3 * (c * T) ^ 2)) ^ 2 := by rw [← e]; ring
    rw [e2]
    nlinarith [sq_nonneg (P * (2 * l ^ 2 - 3 * (c * T) ^ 2))]

/-- Norm one over the base, `P l a² = 1` with `P ≥ 1` the full angle, needs `h > 1`. -/
theorem one_lt_of_unit_charge_base {c T l h a P : K} (hc : 0 < c) (hl : 0 < l) (hT : 1 ≤ 2 * T) (hP : 1 ≤ P)
    (hA : h * a ^ 2 * l ^ 2 = 2 * T * l + 3 * c * T ^ 2) (hN : P * l * a ^ 2 = 1) : 1 < h := by
  have hT0 : 0 < T := by linarith
  have h1 : h * l = P * (2 * T * l + 3 * c * T ^ 2) := by linear_combination P * hA - h * l * hN
  have h2 : 0 < 3 * c * T ^ 2 := by positivity
  have h3 : l ≤ 2 * T * l := by nlinarith
  have h4 : 2 * T * l + 3 * c * T ^ 2 ≤ P * (2 * T * l + 3 * c * T ^ 2) := by
    nlinarith [mul_pos hT0 hl]
  exact lt_of_mul_lt_mul_right (by linarith : 1 * l < h * l) hl.le

/-- Norm one over the total space, `(P l a)² = 1` with `P ≥ 2` the full angle and `c = 1`, needs `h > 1`. -/
theorem one_lt_of_unit_charge_total {T l h a P : K} (hl : 0 < l) (hT : 1 ≤ 2 * T) (hP : 2 ≤ P)
    (hA : h * a ^ 2 * l ^ 2 = 2 * T * l + 3 * T ^ 2) (hN : P ^ 2 * l ^ 2 * a ^ 2 = 1) : 1 < h := by
  have hT0 : 0 < T := by linarith
  have h1 : h = P ^ 2 * (2 * T * l + 3 * T ^ 2) := by linear_combination P ^ 2 * hA - h * hN
  have h2 : 4 ≤ P ^ 2 := by nlinarith
  have h3 : 0 < 2 * T * l := by positivity
  have h4 : 1 ≤ 4 * T ^ 2 := by nlinarith
  rw [h1]
  nlinarith [mul_nonneg (sub_nonneg.mpr h2) (by positivity : 0 ≤ 2 * T * l + 3 * T ^ 2)]

end QOU.Gravity.ChargedMatterCoupling
