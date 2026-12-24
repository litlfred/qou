/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.LineBelowParamNeZero
import QOU.Transcendental.MathlibExt.FaddeevIntegral.LineBelowLtExpPeriod
import QOU.Transcendental.MathlibExt.FaddeevIntegral.RegIntegrandDiv
import QOU.Transcendental.MathlibExt.FaddeevIntegral.NormIntegrandLeTail
import QOU.Transcendental.MathlibExt.FaddeevIntegral.BoundedOnStrip

/-!
# The integrand tends to zero uniformly in the strip

Archimedean step: T3 `strip_decay`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {c : ℝ} {a w : ℂ}

/-- The integrand tends to zero uniformly in the strip. -/
theorem strip_decay (hg : LineBelow c a) (h0 : 0 < w.re) (h1 : w.re < a.re) :
    ∃ B : ℝ → ℝ, Tendsto B atTop (𝓝 0) ∧ ∀ s : ℂ, c ≤ s.re → s.re ≤ c + (expPeriod a).im → 1 ≤ |s.im| →
      ‖regIntegrand a w s / (s - (expPeriod a).im)‖ ≤ B |s.im| := by
  obtain ⟨ε, hε, hε0, hε1⟩ : ∃ ε > 0, ε ≤ w.re ∧ w.re + ε ≤ a.re :=
    ⟨min w.re (a.re - w.re), lt_min h0 (by linarith), min_le_left _ _,
      by linarith [min_le_right w.re (a.re - w.re)]⟩
  have hc := hg.1
  have hare := hg.2.1
  have hP0 : 0 < (expPeriod a).im := hc.trans hg.lt_expPeriod
  generalize hM : c + (expPeriod a).im = M
  have hM0 : 0 < M := by linarith
  obtain ⟨R, hR⟩ : ∃ R, R = (1 + |a.im| * M) / a.re + |(expPeriod a).re| := ⟨_, rfl⟩
  have hR0 : 0 ≤ R := by rw [hR]; positivity
  obtain ⟨C, hC⟩ := bounded_on_strip (w := w) hg R
  rw [hM] at hC
  obtain ⟨W, hW⟩ : ∃ W, W = 2 * Real.exp (|w.im| * M + |a.im| * M) := ⟨_, rfl⟩
  have hW0 : 0 ≤ W := by rw [hW]; positivity
  refine ⟨fun y => (|C| * Real.exp (ε * R) + W * Real.exp (ε * |(expPeriod a).re|)) * Real.exp (-(ε * y)), ?_, ?_⟩
  · have : Tendsto (fun y : ℝ => Real.exp (-(ε * y))) atTop (𝓝 0) :=
      Real.tendsto_exp_neg_atTop_nhds_zero.comp (tendsto_id.const_mul_atTop hε)
    simpa using this.const_mul (|C| * Real.exp (ε * R) + W * Real.exp (ε * |(expPeriod a).re|))
  intro s h2 h3 h4
  beta_reduce
  rw [add_mul, mul_assoc, mul_assoc, ← Real.exp_add, ← Real.exp_add]
  rcases le_or_gt |s.im| R with h5 | h5
  · have h6 := hC s h2 h3 h4 h5
    have h7 : 1 ≤ Real.exp (ε * R + -(ε * |s.im|)) := Real.one_le_exp (by nlinarith)
    have h8 := le_mul_of_one_le_right (abs_nonneg C) h7
    have h9 : 0 ≤ W * Real.exp (ε * |(expPeriod a).re| + -(ε * |s.im|)) := by positivity
    linarith [le_abs_self C]
  · rw [regIntegrand_div hg.param_ne_zero (fun h => by rw [h] at h4; norm_num at h4)]
    have hre : (rotated (expPeriod a) s).re = (expPeriod a).re - s.im := by simp [rotated]; ring
    have him := rotated_im (expPeriod a) s
    have hsre : |s.re| ≤ M := abs_le.2 ⟨by linarith, h3⟩
    have h6 : |s.im| - |(expPeriod a).re| ≤ |(expPeriod a).re - s.im| := by
      rw [abs_sub_comm (expPeriod a).re]; exact abs_sub_abs_le_abs_sub _ _
    have h8 : 1 ≤ |(a * rotated (expPeriod a) s).re| := by
      rw [mul_re, hre, him]
      have h7 : (1 + |a.im| * M) / a.re ≤ |(expPeriod a).re - s.im| := by linarith
      rw [div_le_iff₀ hare] at h7
      have h10 := abs_sub_abs_le_abs_sub (a.re * ((expPeriod a).re - s.im)) (a.im * s.re)
      have haim : |a.im * s.re| ≤ |a.im| * M := by rw [abs_mul]; gcongr
      rw [abs_mul, abs_of_pos hare] at h10; linarith
    have h9 := norm_integrand_le_tail (M := M) hε0 hε1 (t := rotated (expPeriod a) s) (by rw [him]; exact hsre) h8
    rw [← hW, hre] at h9
    have h10 : Real.exp (-(ε * |(expPeriod a).re - s.im|)) ≤ Real.exp (ε * |(expPeriod a).re| + -(ε * |s.im|)) :=
      Real.exp_le_exp.2 (by nlinarith)
    have h11 : 0 ≤ |C| * Real.exp (ε * R + -(ε * |s.im|)) := by positivity
    linarith [mul_le_mul_of_nonneg_left h10 hW0]

end Complex.Faddeev
