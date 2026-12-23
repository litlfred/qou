/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.KernelFamilyNormLe
import QOU.Transcendental.MathlibExt.FaddeevIntegral.KernelFamilyExpInvDiv
import QOU.Transcendental.MathlibExt.FaddeevIntegral.LineBelowLtExpPeriod
import QOU.Transcendental.MathlibExt.FaddeevIntegral.IntegralExpInv
import QOU.Transcendental.MathlibExt.FaddeevIntegral.HasDerivAtSingleIntegral
import QOU.Transcendental.MathlibExt.FaddeevIntegral.TendstoZeroOfDecay

/-!
# The single integral: `exp (∫ e^{wt}/((e^{at}-1)t) dt) = 1/(1 - e^{2πi w/a})`

Archimedean step: T3 `exp_singleIntegral`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {c : ℝ} {a w : ℂ}

/-- **The single integral:** `exp (∫ e^{wt}/((e^{at}-1)t) dt) = 1/(1 - e^{2πi w/a})`. -/
theorem exp_singleIntegral (hg : LineBelow c a) (h0 : 0 < w.re) (h1 : w.re < a.re) :
    exp (singleIntegral c a w) * (1 - exp (w * expPeriod a)) = 1 := by
  let S : Set ℂ := {w | 0 < w.re ∧ w.re < a.re}
  have hSo : IsOpen S := (isOpen_lt continuous_const continuous_re).inter (isOpen_lt continuous_re continuous_const)
  have hSc : IsPreconnected S :=
    ((convex_halfSpace_gt reLm.isLinear 0).inter (convex_halfSpace_lt reLm.isLinear a.re)).isPreconnected
  have hd : ∀ z ∈ S, HasDerivAt (fun w => exp (singleIntegral c a w) * (1 - exp (w * expPeriod a))) 0 z := fun z hz => by
    have h2 : HasDerivAt (fun w => exp (w * expPeriod a)) (exp (z * expPeriod a) * (1 * expPeriod a)) z :=
      ((hasDerivAt_id z).mul_const (expPeriod a)).cexp
    refine ((hasDerivAt_singleIntegral hg hz.1 hz.2).cexp.mul (h2.const_sub 1)).congr_deriv ?_
    linear_combination exp (singleIntegral c a z) * integral_expInv hg hz.1 hz.2
  have hconst : ∀ z ∈ S, exp (singleIntegral c a z) * (1 - exp (z * expPeriod a)) = exp (singleIntegral c a w) * (1 - exp (w * expPeriod a)) :=
    fun z hz => hSo.is_const_of_deriv_eq_zero hSc (fun z hz => (hd z hz).differentiableAt.differentiableWithinAt)
      (fun z hz => (hd z hz).deriv) hz ⟨h0, h1⟩
  obtain ⟨C, hC⟩ := (kernelFamily_expInv_div hg).norm_le c (ε := min w.re (a.re - w.re)) (lt_min h0 (by linarith))
  have l1 : Tendsto (fun y : ℝ => singleIntegral c a (w + y * I)) atTop (𝓝 0) := tendsto_zero_of_decay hg.1 fun y =>
    hC _ (by simp) (by have := min_le_right w.re (a.re - w.re); simp only [add_re, mul_re, ofReal_re, I_re, mul_zero, ofReal_im, I_im, mul_one, sub_self, add_zero]; linarith)
  have hP : 0 < (expPeriod a).im := hg.1.trans hg.lt_expPeriod
  have l2 : Tendsto (fun y : ℝ => exp ((w + y * I) * expPeriod a)) atTop (𝓝 0) := by
    refine squeeze_zero_norm (a := fun y : ℝ => Real.exp (w.re * (expPeriod a).re - w.im * (expPeriod a).im) * Real.exp (-(y * (expPeriod a).im)))
      (fun y => ?_) ?_
    · beta_reduce; rw [norm_exp, ← Real.exp_add]; refine Real.exp_le_exp.2 (le_of_eq ?_); simp [mul_re]; ring
    · simpa using (Real.tendsto_exp_neg_atTop_nhds_zero.comp (tendsto_id.atTop_mul_const hP)).const_mul
        (Real.exp (w.re * (expPeriod a).re - w.im * (expPeriod a).im))
  have l3 : Tendsto (fun y : ℝ => exp (singleIntegral c a (w + y * I)) * (1 - exp ((w + y * I) * expPeriod a))) atTop (𝓝 1) := by
    simpa using ((continuous_exp.tendsto 0).comp l1).mul (l2.const_sub 1)
  refine tendsto_nhds_unique ?_ l3
  exact tendsto_const_nhds.congr fun y => (hconst _ ⟨by simpa using h0, by simpa using h1⟩).symm

end Complex.Faddeev
