import QOU.Transcendental.QCalculus.FigureEightResurgence.KernelShift

/-!
# The shifted integrand

One step of the chain in `FigureEightResurgence.lean`.

At this height `|e^{2πiw/b}| ≤ e^{−π}`, so the denominator is at least `1/4`.

Archimedean step: T3 kernel_shift_le
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- At height at least `b/2` the shifted integrand is at most four times the integrand. -/
theorem kernel_shift_le {b : ℝ} (hb : 0 < b) {w : ℂ} (hw : b / 2 ≤ w.im) :
    ‖Complex.Faddeev.stateKernel b 0 w * exp (-(2 * Real.pi * I * (b : ℂ)⁻¹) * w)‖ ≤
      4 * ‖Complex.Faddeev.stateKernel b 0 (w + (b : ℂ)⁻¹)‖ := by
  have nX : ‖exp (2 * Real.pi * I * (b : ℂ)⁻¹ * w)‖ ≤ 1 / 2 := by
    rw [norm_exp, show (2 * Real.pi * I * (b : ℂ)⁻¹ * w) = ((2 * Real.pi * b⁻¹ : ℝ) : ℂ) * (I * w) by push_cast; ring,
      re_ofReal_mul, I_mul_re]
    have h1 : b⁻¹ * (b / 2) ≤ b⁻¹ * w.im := by gcongr
    rw [show b⁻¹ * (b / 2) = 1 / 2 by field_simp] at h1
    have h2 : 2 * Real.pi * b⁻¹ * -w.im ≤ -1 := by nlinarith [Real.pi_gt_three]
    refine (Real.exp_le_exp.2 h2).trans ?_
    rw [Real.exp_neg, one_div]
    exact inv_anti₀ two_pos (by linarith [Real.add_one_le_exp (1 : ℝ)])
  have X1 : exp (2 * Real.pi * I * (b : ℂ)⁻¹ * w) ≠ 1 := fun h => by rw [h, norm_one] at nX; norm_num at nX
  rw [kernel_shift (by simpa using hb) X1, norm_neg, norm_div, norm_pow]
  have h3 : 1 / 2 ≤ ‖1 - exp (2 * Real.pi * I * (b : ℂ)⁻¹ * w)‖ := by
    have := norm_sub_norm_le (1 : ℂ) (exp (2 * Real.pi * I * (b : ℂ)⁻¹ * w))
    rw [norm_one] at this; linarith
  have h4 : (1 / 2 : ℝ) ^ 2 ≤ ‖1 - exp (2 * Real.pi * I * (b : ℂ)⁻¹ * w)‖ ^ 2 := by gcongr
  rw [div_le_iff₀ (by positivity)]
  nlinarith [norm_nonneg (Complex.Faddeev.stateKernel b 0 (w + (b : ℂ)⁻¹))]

end QOU.QCalculus.FigureEightResurgence
