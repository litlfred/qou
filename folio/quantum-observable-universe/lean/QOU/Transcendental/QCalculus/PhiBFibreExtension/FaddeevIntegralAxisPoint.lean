/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.AxisDefs
import QOU.Transcendental.QCalculus.FaddeevPhiBRealIntegral
import QOU.Transcendental.QCalculus.PhiBFibreExtension.QuarterIntegralAxisIntegrand

/-!
# Faddeev's quantum dilogarithm for real `b`

Archimedean step: T3 `faddeevIntegral_axisPoint`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric
open QOU.MathlibExt.FaddeevPhiBRealIntegral (kernel J phase phiB integrableOn_kernel_Ioi_zero)

namespace Complex.Faddeev

/-- On the axis Faddeev's contour integral is `i` times the real phase integral. -/
theorem faddeevIntegral_axisPoint {b c : ℝ} (hb : 0 < b) (hc : 0 < c) (h1 : c * b < Real.pi) (h2 : c * b⁻¹ < Real.pi) (x : ℝ) :
    faddeevIntegral (2 * c) b (axisPoint b x) = (phase b x : ℂ) * I := by
  rw [← quarter_integral_axisIntegrand hb hc h1 h2]
  unfold faddeevIntegral
  have h := Measure.integral_comp_mul_left (fun t : ℝ => exp (axisPoint b x * contour (2 * c) t) *
    (expInv b (contour (2 * c) t) * expInv (b:ℂ)⁻¹ (contour (2 * c) t) * (contour (2 * c) t)⁻¹)) 2
  have h2 : ∫ t : ℝ, exp (axisPoint b x * contour (2 * c) t) *
    (expInv b (contour (2 * c) t) * expInv (b:ℂ)⁻¹ (contour (2 * c) t) * (contour (2 * c) t)⁻¹)
      = 2 * ∫ t : ℝ, exp (axisPoint b x * contour (2 * c) (2 * t)) *
    (expInv b (contour (2 * c) (2 * t)) * expInv (b:ℂ)⁻¹ (contour (2 * c) (2 * t)) * (contour (2 * c) (2 * t))⁻¹) := by
    rw [h, abs_of_pos (by norm_num : (0:ℝ) < 2⁻¹), real_smul]; push_cast; ring
  rw [h2, ← integral_const_mul, ← integral_const_mul]
  refine integral_congr_ae (Eventually.of_forall fun t => ?_)
  have hs : contour (2 * c) (2 * t) = 2 * ((t:ℂ) + c * I) := by unfold contour; push_cast; ring
  simp only [hs]
  generalize (t:ℂ) + c * I = s
  have ei : ∀ a : ℂ, expInv a (2 * s) = exp (-(a * s)) * (2 * sinh (a * s))⁻¹ := fun a => by
    unfold expInv
    rw [show exp (a * (2 * s)) - 1 = exp (a * s) * (2 * sinh (a * s)) by
      rw [two_sinh, mul_sub, ← exp_add, ← exp_add, add_neg_cancel, exp_zero]; congr 2; ring, mul_inv, exp_neg]
  rw [ei, ei]
  unfold axisIntegrand axisPoint
  have hx : exp (((b:ℂ) + (b:ℂ)⁻¹) / 2 * (2 * s) - I * x * (2 * s)) * (exp (-(b * s)) * exp (-((b:ℂ)⁻¹ * s))) = exp (-(2 * I * x * s)) := by
    rw [← exp_add, ← exp_add]; congr 1; ring
  rw [sub_mul, ← hx, show s / (b:ℂ) = (b:ℂ)⁻¹ * s by rw [div_eq_mul_inv, mul_comm]]
  simp only [div_eq_mul_inv, mul_inv]; ring

end Complex.Faddeev
