/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.LineBelowEventually
import QOU.Transcendental.MathlibExt.FaddeevIntegral.KernelFamilyFaddeev
import QOU.Transcendental.MathlibExt.FaddeevIntegral.LineBelowParamNeZero
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExpNegIntegralInv
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExpNegIntegralHeightOfImPos
import QOU.Transcendental.MathlibExt.FaddeevIntegral.AnalyticAtExpNegIntegral

/-!
# The integral does not depend on the height of the line

Archimedean step: T3 `expNegIntegral_height`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {c : ℝ} {b w : ℂ}

/-- The integral does not depend on the height of the line. -/
theorem expNegIntegral_height {c' : ℝ} (hg : LineBelow c b) (hg' : LineBelow c b⁻¹) (kg : LineBelow c' b) (kg' : LineBelow c' b⁻¹)
    (h0 : 0 < w.re) (h1 : w.re < b.re + b⁻¹.re) : expNegIntegral c b w = expNegIntegral c' b w := by
  have hb := hg.2.1
  have hb0 := hg.param_ne_zero
  have hin : Tendsto (fun b : ℂ => b⁻¹) (𝓝 b) (𝓝 b⁻¹) := (continuousAt_inv₀ hb0).tendsto
  have t1 : ContinuousAt (fun b => expNegIntegral c b w) b :=
    ContinuousAt.comp (f := fun b => (w, b)) (analyticAt_expNegIntegral hg hg' h0 h1).continuousAt (by fun_prop)
  have t2 : ContinuousAt (fun b => expNegIntegral c' b w) b :=
    ContinuousAt.comp (f := fun b => (w, b)) (analyticAt_expNegIntegral kg kg' h0 h1).continuousAt (by fun_prop)
  let s : ℕ → ℂ := fun n => b + ((if 0 ≤ b.im then 1 else -1 : ℝ) * (1 / ((n:ℝ) + 1)) : ℝ) * I
  have hs : Tendsto s atTop (𝓝 b) := by
    have h2 : Tendsto (fun n : ℕ => (if 0 ≤ b.im then 1 else -1 : ℝ) * (1 / ((n:ℝ) + 1))) atTop (𝓝 0) := by
      simpa using (tendsto_one_div_add_atTop_nhds_zero_nat).const_mul (if 0 ≤ b.im then 1 else -1 : ℝ)
    have h3 := (((continuous_ofReal.tendsto 0).comp h2).mul_const I).const_add b
    rw [show ((0:ℝ):ℂ) * I = 0 by simp, add_zero] at h3
    exact h3
  have hrho : ContinuousAt (fun b : ℂ => b.re + b⁻¹.re) b := (kernelFamily_faddeev hg hg').rho
  have hev : ∀ᶠ n in atTop, expNegIntegral c (s n) w = expNegIntegral c' (s n) w := by
    filter_upwards [hs.eventually hg.eventually, hs.eventually (hin.eventually hg'.eventually),
      hs.eventually kg.eventually, hs.eventually (hin.eventually kg'.eventually),
      hs.eventually (hrho.eventually (lt_mem_nhds h1))] with n a1 a2 a3 a4 a5
    have hp : (0:ℝ) < 1 / ((n:ℝ) + 1) := by positivity
    have him : (s n).im = b.im + (if 0 ≤ b.im then 1 else -1 : ℝ) * (1 / ((n:ℝ) + 1)) := by simp [s]
    by_cases h : 0 ≤ b.im
    · rw [if_pos h, one_mul] at him
      exact expNegIntegral_height_of_im_pos a1 a2 a3 a4 (by linarith) h0 a5
    · rw [if_neg h] at him
      have h5 : (s n).im < 0 := by push_neg at h; linarith
      rw [← expNegIntegral_inv c, ← expNegIntegral_inv c']
      refine expNegIntegral_height_of_im_pos a2 (by rwa [inv_inv]) a4 (by rwa [inv_inv]) ?_ h0 (by rw [inv_inv]; linarith)
      rw [inv_im]; exact div_pos (by linarith) (normSq_pos.2 a1.param_ne_zero)
  exact tendsto_nhds_unique ((t1.tendsto.comp hs).congr' hev) (t2.tendsto.comp hs)

end Complex.Faddeev
