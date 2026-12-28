import QOU.Transcendental.QCalculus.FigureEightResurgence.Defs

/-!
# `sinh z` near `0`

One step of the chain in `FigureEightResurgence.lean`.

Taylor's formula for `e^z` and `e^{−z}` to second order.

Archimedean step: T2 norm_sinh_sub_le
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- `|sinh z − z| ≤ |z|³ e^{|z|}`. -/
theorem norm_sinh_sub_le (z : ℂ) : ‖sinh z - z‖ ≤ ‖z‖ ^ 3 * Real.exp ‖z‖ := by
  have t1 := norm_exp_sub_sum_le_norm_mul_exp z 3
  have t2 := norm_exp_sub_sum_le_norm_mul_exp (-z) 3
  rw [norm_neg] at t2
  have e1 : sinh z - z = ((exp z - ∑ m ∈ Finset.range 3, z ^ m / (m.factorial : ℂ)) -
      (exp (-z) - ∑ m ∈ Finset.range 3, (-z) ^ m / (m.factorial : ℂ))) / 2 := by
    rw [sinh]; simp [Finset.sum_range_succ, Nat.factorial]; ring
  rw [e1, norm_div, Complex.norm_ofNat]
  have := (norm_sub_le _ _).trans (add_le_add t1 t2)
  linarith

end QOU.QCalculus.FigureEightResurgence
