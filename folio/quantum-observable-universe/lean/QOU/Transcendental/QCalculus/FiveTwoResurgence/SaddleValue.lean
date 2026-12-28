import QOU.Transcendental.MathlibExt.StateAxis.Defs
import QOU.Transcendental.MathlibExt.FigureEightGrowth.EdgeExponents.HasDerivAtReLi
import QOU.Transcendental.QCalculus.ComplexDilogarithmOnCut.CLiTwoOne

/-!
# The largest term and the saddle of the other knot

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 saddle_value
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory

open Complex.StateAxis MathlibExt.FigureEightGrowth in
/-- The largest exponent of the terms, divided by `2π`, and the value of the exponent of `5₂` at `−1 + ic` add up to `π/4`. -/
theorem saddle_value {x : ℝ} : (-x ^ 2 + 3 * (reLi 0 - reLi (-x))) / (2 * Real.pi) =
    Real.pi / 4 - upper 2 (-1) (-1 + (x / Real.pi : ℝ) * I) := by
  have pi := Real.pi_pos
  have pc : (Real.pi : ℂ) ≠ 0 := by exact_mod_cast pi.ne'
  have r0 : reLi 0 = Real.pi ^ 2 / 6 := by
    unfold reLi; rw [ofReal_zero, exp_zero, QOU.MathlibExt.cLiTwo_one, ofReal_re]
  have e : -exp (Real.pi * I * (-1 + (x / Real.pi : ℝ) * I)) = exp ((-x : ℝ) : ℂ) := by
    have k : (Real.pi * I * (-1 + (x / Real.pi : ℝ) * I) : ℂ) = ((-x : ℝ) : ℂ) - Real.pi * I := by
      push_cast; field_simp; linear_combination (x : ℂ) * I_sq
    rw [k, exp_sub, exp_pi_mul_I]; ring
  have s : ((-1 + (x / Real.pi : ℝ) * I : ℂ) ^ 2).re = 1 - (x / Real.pi) ^ 2 := by
    rw [sq, mul_re]; simp; ring
  have s1 : (-1 + (x / Real.pi : ℝ) * I : ℂ).re = -1 := by simp
  rw [upper, e, s, s1, r0]
  unfold reLi
  push_cast
  field_simp
  ring

end QOU.QCalculus.FiveTwoResurgence
