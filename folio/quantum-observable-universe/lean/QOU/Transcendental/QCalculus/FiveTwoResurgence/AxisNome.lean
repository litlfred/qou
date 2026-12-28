import QOU.Transcendental.MathlibExt.StateAxis.AxisRoot
import QOU.Transcendental.QCalculus.FigureEightResurgence.NormEEq

/-!
# The nome on the imaginary axis

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 axis_nome
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev
open FigureEightResurgence (nrm)

open QOU.QCalculus.GaroufalidisWheelerSlash in
/-- For `b² = it`, `0 < t < 1`: `−ib` is the complex conjugate of `b`, and `|e(−1/b²)| = e^{−2π/t} ≤ t`. -/
theorem axis_nome {t : ℝ} (ht : 0 < t) (t1 : t < 1) {b : ℂ} (hr : 0 < b.re) (hb : b ^ 2 = t * I) :
    -(I * b) = (starRingEnd ℂ) b ∧ 0 < b.im ∧ ‖b‖ < 1 ∧ ‖e (-1 / b ^ 2)‖ = Real.exp (-(2 * Real.pi / t)) ∧
      ‖e (-1 / b ^ 2)‖ ≤ t := by
  have pi := Real.pi_gt_three
  obtain ⟨eb, et⟩ := Complex.StateAxis.axis_root ht hb
  have im : b.im = b.re := by have := congrArg im eb; simpa using this
  have nb : ‖b‖ ^ 2 = t := by rw [← norm_pow, hb, norm_mul, norm_I, mul_one, norm_real, Real.norm_of_nonneg ht.le]
  have κe : ‖e (-1 / b ^ 2)‖ = Real.exp (-(2 * Real.pi / t)) := by
    rw [(FigureEightResurgence.norm_e_eq (b ^ 2)).2, hb]
    congr 2
    have : (t * I : ℂ).im / normSq (t * I) = 1 / t := by simp
    rw [this]; ring
  refine ⟨by apply Complex.ext <;> simp [im], im ▸ hr, by nlinarith [norm_nonneg b], κe, ?_⟩
  rw [κe, Real.exp_neg]
  refine inv_le_of_inv_le₀ ht ?_
  have := Real.add_one_le_exp (2 * Real.pi / t)
  have : t⁻¹ ≤ 2 * Real.pi / t := by rw [inv_eq_one_div]; gcongr; linarith
  linarith

end QOU.QCalculus.FiveTwoResurgence
