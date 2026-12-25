/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.MathlibExt.GaussPoly.AbsSumSubIntegralGaussPolyLe

/-!
# The half-decay constant summed past the degree

`gaussHalfConst a q` may be summed over any range `range (n + 1)` with `natDegree q ≤ n`: the
extra coefficients vanish. Lets the constant of an explicit polynomial (the 4₁ model, degree ≤ 6)
be written without its `natDegree`.

Archimedean step: T3 gaussHalfConst_eq_sum_range
-/

namespace MathlibExt

open Real Polynomial

theorem gaussHalfConst_eq_sum_range {a : ℝ} {q : ℝ[X]} {n : ℕ} (hn : q.natDegree ≤ n) :
    gaussHalfConst a q = ∑ i ∈ Finset.range (n + 1), |q.coeff i| * gaussPowBound (a / 2) i := by
  unfold gaussHalfConst
  refine Finset.sum_subset (fun x hx => by simp only [Finset.mem_range] at hx ⊢; omega) fun i hi hni => ?_
  rw [Finset.mem_range, not_lt] at hni
  rw [coeff_eq_zero_of_natDegree_lt (by omega), abs_zero, zero_mul]

end MathlibExt
