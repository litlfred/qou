import QOU.Transcendental.MathlibExt.MedianSum.QSeries.HasDerivAtQser

/-!
# The mean of the two ray integrals of a `q`-series: `medConst_step`

A step of `QSeries`.

Archimedean step: T2 medConst_step
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology

namespace MathlibExt.MedianSum

/-- The constant `2 Γ(p+1) (i / 2π)^{p+1}`. -/
noncomputable def medConst (p : ℝ) : ℂ :=
  2 * Gamma (p + 1) * exp ((p + 1) * (Real.pi / 2 * I - Real.log (2 * Real.pi)))

theorem medConst_step {p : ℝ} (hp : p ≠ 0) :
    medConst p * (2 * Real.pi * I) = -p * medConst (p - 1) := by
  have h0 : (2 * Real.pi : ℂ) ≠ 0 := by simp [Real.pi_ne_zero]
  have h1 : exp (Real.pi / 2 * I - Real.log (2 * Real.pi)) = I / (2 * Real.pi) := by
    rw [exp_sub, exp_pi_div_two_mul_I, ← ofReal_exp, Real.exp_log (by positivity)]; push_cast; rfl
  have h2 : exp ((p + 1) * (Real.pi / 2 * I - Real.log (2 * Real.pi))) =
      exp (p * (Real.pi / 2 * I - Real.log (2 * Real.pi))) * (I / (2 * Real.pi)) := by
    rw [← h1, ← exp_add]; ring_nf
  have h3 : ((p - 1 : ℝ) : ℂ) + 1 = p := by push_cast; ring
  rw [medConst, medConst, h3, h2, Gamma_add_one _ (ofReal_ne_zero.2 hp)]
  field_simp
  linear_combination ((p : ℂ) * Gamma p) * I_sq

end MathlibExt.MedianSum
