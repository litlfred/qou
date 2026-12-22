/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.AxisDefs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExtensionEq
import QOU.Transcendental.MathlibExt.FaddeevIntegral.HalfPlaneValueEq
import QOU.Transcendental.MathlibExt.FaddeevIntegral.LineBelowEventually
import QOU.Transcendental.MathlibExt.FaddeevIntegral.StripValueEq
import QOU.Transcendental.QCalculus.FaddeevPhiBRealIntegral
import QOU.Transcendental.QCalculus.PhiBFibreExtension.FaddeevIntegralAxisPoint

/-!
# Faddeev's quantum dilogarithm for real `b`

Archimedean step: T3 `phiB_eq_extension_inv`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric
open QOU.MathlibExt.FaddeevPhiBRealIntegral (kernel J phase phiB integrableOn_kernel_Ioi_zero)

namespace Complex.Faddeev

/-- **The real integral `phiB b` is the reciprocal of the continued Faddeev integral on the axis.** -/
theorem phiB_eq_extension_inv {b : ℝ} (hb : 0 < b) (x : ℝ) : phiB b x = (extension b (axisPoint b x))⁻¹ := by
  have hbi := inv_pos.2 hb
  have hre : (axisPoint b x).re = (b + b⁻¹) / 2 := by
    unfold axisPoint; rw [← ofReal_inv]; simp
  obtain ⟨c, hc, hcm⟩ := exists_between (lt_min (div_pos Real.pi_pos hb) (mul_pos Real.pi_pos hb))
  have h1 : c * b < Real.pi := (lt_div_iff₀ hb).1 (hcm.trans_le (min_le_left _ _))
  have h2 : c * b⁻¹ < Real.pi := by
    rw [mul_inv_lt_iff₀ hb]; exact hcm.trans_le (min_le_right _ _)
  have g1 : LineBelow (2 * c) (b:ℂ) := ⟨by positivity, by simpa using hb, by
    rw [normSq_ofReal, ofReal_re]; nlinarith⟩
  have g2 : LineBelow (2 * c) (b:ℂ)⁻¹ := ⟨by positivity, by rw [← ofReal_inv]; simpa using hb, by
    rw [← ofReal_inv, normSq_ofReal, ofReal_re]; nlinarith⟩
  have h0 : 0 < (axisPoint b x).re := by rw [hre]; positivity
  have h3 : (axisPoint b x).re < (b:ℂ).re + (b:ℂ)⁻¹.re := by
    rw [hre, ← ofReal_inv, ofReal_re, ofReal_re]; linarith
  have hb' : 0 < (b:ℂ).re := by simpa using hb
  rw [extension_eq hb' (m := 0) (by simpa using h0) (by simp)]
  simp only [shiftLeft, Finset.range_zero, Finset.prod_empty, div_one, Nat.cast_zero, zero_mul, add_zero]
  rw [halfPlaneValue_eq hb' h0 (n := 0) (by constructor <;> simp only [Nat.cast_zero, zero_mul, sub_zero] <;> linarith)]
  simp only [shiftRight, Finset.range_zero, Finset.prod_empty, mul_one, Nat.cast_zero, zero_mul, sub_zero]
  rw [stripValue_eq g1 g2 h0 h3, expNegIntegral, faddeevIntegral_axisPoint hb hc h1 h2, ← exp_neg, neg_neg, phiB]

end Complex.Faddeev
