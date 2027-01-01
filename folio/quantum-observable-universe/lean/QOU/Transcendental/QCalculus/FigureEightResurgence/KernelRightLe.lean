import QOU.Transcendental.QCalculus.FigureEightResurgence.KernelLeOne
import QOU.Transcendental.QCalculus.FigureEightResurgence.RightPointwise
import Mathlib.MeasureTheory.Integral.IntegralEqImproper

/-!
# The integrand between the lines

One step of the chain in `FigureEightResurgence.lean`.

On the left half the integrand is at most `1`. On the right half the exponent is at most the volume
over `2πb²` plus a constant.

Archimedean step: T3 kernel_right_le
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- Between the two lines `Re θ = ±1` the integrand at height `b/2` is at most `e^{3π} e^{V/(2πb²)}`. -/
theorem kernel_right_le {b : ℝ} (hb : 0 < b) {x : ℝ} (hx0 : -1 ≤ x) (hx1 : x ≤ 1) {w : ℂ}
    (hw : 2 * b * w = 1 + b ^ 2 + x + (b ^ 2 : ℝ) * I) :
    ‖nrm b * Complex.Faddeev.stateKernel b 0 w‖ ≤ Real.exp (3 * Real.pi) * Real.exp (volR / b ^ 2) := by
  have hτ : 0 < b ^ 2 := by positivity
  have v0 : 0 ≤ volR := by
    obtain ⟨-, h1, h2⟩ := integral_le_vol (x := 0) le_rfl zero_le_one
    exact (setIntegral_nonneg measurableSet_Ioi h1).trans h2
  rw [← Real.exp_add]
  rcases le_total x 0 with h | h
  · refine (kernel_le_one hb (x := -x) (ω := b ^ 2) (by linarith) (by linarith) (by rw [hw]; push_cast; ring)).trans
      (Real.one_le_exp (by positivity))
  obtain ⟨i1, -, v1⟩ := integral_le_vol h hx1
  have i2 : Integrable fun s : ℝ => 6 * b ^ 2 * (1 + (b ^ 2 * s) ^ 2)⁻¹ :=
    (integrable_inv_one_add_sq.comp_mul_left' hτ.ne').const_mul _
  have e2 : ∫ s in Ioi (0 : ℝ), 6 * b ^ 2 * (1 + (b ^ 2 * s) ^ 2)⁻¹ = 3 * Real.pi := by
    rw [integral_const_mul, integral_comp_mul_left_Ioi (fun s : ℝ => (1 + s ^ 2)⁻¹) 0 hτ, mul_zero,
      integral_Ioi_inv_one_add_sq, Real.arctan_zero, smul_eq_mul]
    field_simp; ring
  refine (norm_kernel_le hb (y := x) (ω := b ^ 2) (w := w) (by rw [abs_of_nonneg h]; linarith)
    (by rw [hw]) ((i1.const_mul (1 / b ^ 2)).add i2.integrableOn)
    fun s hs => right_pointwise hτ hs h hx1).trans (Real.exp_le_exp.2 ?_)
  refine (integral_add (f := fun s => 1 / b ^ 2 * ((x - Real.sinh (x * s) / Real.sinh s) / s ^ 2))
    (i1.const_mul _) i2.integrableOn).le.trans ?_
  rw [integral_const_mul, e2, one_div_mul_eq_div]
  have : (∫ s in Ioi (0 : ℝ), (x - Real.sinh (x * s) / Real.sinh s) / s ^ 2) / b ^ 2 ≤ volR / b ^ 2 := by gcongr
  linarith

end QOU.QCalculus.FigureEightResurgence
