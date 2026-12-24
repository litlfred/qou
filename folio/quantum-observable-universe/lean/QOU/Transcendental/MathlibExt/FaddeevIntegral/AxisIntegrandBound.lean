/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.AxisDefs

/-!
# Faddeev's integral on the axis

Archimedean step: T3 `axisIntegrand_bound`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

/-- exponential, hence quadratic, decay of the integrand -/
theorem axisIntegrand_bound {b : ℝ} (hb : 0 < b) (x c : ℝ) : ∃ C X : ℝ, ∀ s : ℂ, 0 ≤ s.im → s.im ≤ c → X ≤ |s.re| →
    ‖axisIntegrand b x s‖ ≤ C / s.re ^ 2 := by
  have sb : ∀ a : ℝ, 0 < a → ∀ s : ℂ, 1 ≤ a * |s.re| → Real.exp (a * |s.re|) / 4 ≤ ‖sinh (a * s)‖ := by
    intro a ha s hs
    have h1 : sinh (a * s) = (exp (a * s) - exp (-(a * s))) / 2 := rfl
    have n1 : ‖exp (a * s)‖ = Real.exp (a * s.re) := by rw [norm_exp]; congr 1; simp
    have n2 : ‖exp (-(a * s))‖ = Real.exp (-(a * s.re)) := by rw [norm_exp]; congr 1; simp
    have h2 : Real.exp (a * |s.re|) - Real.exp (-(a * |s.re|)) ≤ ‖exp (a * s) - exp (-(a * s))‖ := by
      rcases le_total 0 s.re with h | h
      · rw [abs_of_nonneg h, ← n1, ← n2]; exact norm_sub_norm_le _ _
      · rw [abs_of_nonpos h, show a * -s.re = -(a * s.re) by ring, neg_neg, ← n1, ← n2, norm_sub_rev]
        exact norm_sub_norm_le _ _
    have h3 : Real.exp (-(a * |s.re|)) ≤ 1 := Real.exp_le_one_iff.2 (by linarith)
    have h4 : 2 ≤ Real.exp (a * |s.re|) := by linarith [Real.add_one_le_exp (a * |s.re|)]
    rw [h1, norm_div]; norm_num; linarith
  have hbi : 0 < b⁻¹ := inv_pos.2 hb
  set ρ := b + b⁻¹ with hρ
  have hρ0 : 0 < ρ := by positivity
  refine ⟨16 * Real.exp (2 * |x| * |c|), max 1 (max b b⁻¹), fun s h0 h1 hs => ?_⟩
  have hy : 1 ≤ |s.re| := (le_max_left _ _).trans hs
  have hy1 : b⁻¹ ≤ |s.re| := (le_max_right _ _).trans ((le_max_right _ _).trans hs)
  have hy2 : b ≤ |s.re| := (le_max_left _ _).trans ((le_max_right _ _).trans hs)
  have k1 := sb b hb s (by rw [← mul_inv_cancel₀ hb.ne']; gcongr)
  have k2 := sb b⁻¹ hbi s (by rw [← inv_mul_cancel₀ hb.ne']; gcongr)
  have hs1 : 1 ≤ ‖s‖ := hy.trans (abs_re_le_norm s)
  have e0 : ‖exp (-(2 * I * x * s))‖ ≤ Real.exp (2 * |x| * |c|) := by
    rw [norm_exp]; refine Real.exp_le_exp.2 ?_
    have : (-(2 * I * x * s)).re = 2 * (x * s.im) := by simp; ring
    rw [this]
    calc 2 * (x * s.im) ≤ 2 * (|x| * |c|) := by
          gcongr; · exact le_abs_self x
          · exact h1.trans (le_abs_self c)
      _ = _ := by ring
  have hdiv : s / b = ((b⁻¹ : ℝ) : ℂ) * s := by push_cast; ring
  have k3 : Real.exp (b * |s.re|) / 4 * (Real.exp (b⁻¹ * |s.re|) / 4) ≤ ‖sinh (b * s) * sinh (s / b)‖ := by
    rw [norm_mul, hdiv]; gcongr
  have k4 : s.re ^ 2 / 16 ≤ Real.exp (b * |s.re|) / 4 * (Real.exp (b⁻¹ * |s.re|) / 4) := by
    have h5 : Real.exp (b * |s.re|) / 4 * (Real.exp (b⁻¹ * |s.re|) / 4) = Real.exp (ρ * |s.re|) / 16 := by
      rw [hρ, add_mul, Real.exp_add]; ring
    have h6 : 2 ≤ ρ := by
      rw [hρ]; have := mul_inv_cancel₀ hb.ne'; nlinarith [sq_nonneg (b - 1), sq_nonneg (b - b⁻¹), sq_nonneg (b + b⁻¹ - 2)]
    have h7 := Real.quadratic_le_exp_of_nonneg (x := ρ * |s.re|) (by positivity)
    have h8 : s.re ^ 2 ≤ (ρ * |s.re|) ^ 2 / 2 := by
      have h10 : 4 ≤ ρ ^ 2 := by nlinarith
      rw [mul_pow, sq_abs]; nlinarith [mul_le_mul_of_nonneg_right h10 (sq_nonneg s.re)]
    have h9 : 0 ≤ ρ * |s.re| := by positivity
    rw [h5]; linarith
  have hr : 0 < s.re ^ 2 := by rw [← sq_abs]; positivity
  unfold axisIntegrand
  rw [norm_div, norm_mul, div_le_div_iff₀ (by
    have : 0 < ‖sinh (b * s) * sinh (s / b)‖ := by linarith
    positivity) hr]
  have hE := Real.exp_pos (2 * |x| * |c|)
  calc _ ≤ Real.exp (2 * |x| * |c|) * s.re ^ 2 := by gcongr
    _ ≤ Real.exp (2 * |x| * |c|) * (16 * ‖sinh (b * s) * sinh (s / b)‖) := by gcongr; linarith
    _ ≤ Real.exp (2 * |x| * |c|) * (16 * (‖s‖ * ‖sinh (b * s) * sinh (s / b)‖)) := by
        gcongr; exact le_mul_of_one_le_left (norm_nonneg _) hs1
    _ = _ := by ring

end Complex.Faddeev
