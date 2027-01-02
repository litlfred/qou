import QOU.Transcendental.MathlibExt.FigureEightGrowth.SumLimit.ExpoFAxis

/-!
# The limit of the sum: `rateB_eq`

A step of `SumLimit`.

Archimedean step: T3 rateB_eq
-/

set_option autoImplicit false

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

variable {u : ℝ}

/-- `β = i/ξ` -/
noncomputable def rateB (u : ℝ) : ℂ := I / xiOf u

theorem rateB_eq (u : ℝ) : rateB u = ((1 / ‖xiOf u‖ ^ 2 : ℝ) : ℂ) * (2 * Real.pi + u * I) := by
  rw [rateB, div_eq_mul_inv, Complex.inv_def, Complex.normSq_eq_norm_sq]
  have : conj (xiOf u) = u - 2 * Real.pi * I := by
    unfold xiOf; simp only [map_add, map_mul, Complex.conj_ofReal, Complex.conj_I, map_ofNat]; ring
  rw [this]; push_cast
  linear_combination (-(2 * Real.pi) * ((‖xiOf u‖ : ℂ) ^ 2)⁻¹) * I_sq

end MathlibExt.FigureEightGrowth
