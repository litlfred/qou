/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.KernelFamilyIntegrable
import QOU.Transcendental.MathlibExt.FaddeevIntegral.KernelFamilyExpInv
import QOU.Transcendental.MathlibExt.FaddeevIntegral.LineBelowParamNeZero
import QOU.Transcendental.MathlibExt.FaddeevIntegral.LineBelowLtExpPeriod
import QOU.Transcendental.MathlibExt.FaddeevIntegral.MulExpPeriod
import QOU.Transcendental.MathlibExt.FaddeevIntegral.RegIntegrandDiv
import QOU.Transcendental.MathlibExt.FaddeevIntegral.RegIntegrandPole
import QOU.Transcendental.MathlibExt.FaddeevIntegral.IsOpenRegDomain
import QOU.Transcendental.MathlibExt.FaddeevIntegral.DifferentiableOnRegIntegrand
import QOU.Transcendental.MathlibExt.FaddeevIntegral.MemRegDomain
import QOU.Transcendental.MathlibExt.FaddeevIntegral.StripDecay

/-!
# One residue: `(1 - e^{2πi w/a}) ∫ e^{wt}/(e^{at}-1) dt = (2πi/a) e^{2πi w/a}`

Archimedean step: T3 `integral_expInv`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {c : ℝ} {a w : ℂ}

/-- **One residue:** `(1 - e^{2πi w/a}) ∫ e^{wt}/(e^{at}-1) dt = (2πi/a) e^{2πi w/a}`. -/
theorem integral_expInv (hg : LineBelow c a) (h0 : 0 < w.re) (h1 : w.re < a.re) :
    (∫ x, exp (w * contour c x) * expInv a (contour c x)) * (1 - exp (w * expPeriod a)) = expPeriod a * exp (w * expPeriod a) := by
  have ha0 := hg.param_ne_zero
  have hc := hg.1
  have hP := hg.lt_expPeriod
  have hPe := re_add_im (expPeriod a)
  have hint : Integrable fun x : ℝ => exp (w * contour c x) * expInv a (contour c x) := (kernelFamily_expInv hg).integrable c h0 h1
  have eA : ∀ y : ℝ, regIntegrand a w (c + y * I) / (c + y * I - (expPeriod a).im)
      = exp (w * contour c ((expPeriod a).re - y)) * expInv a (contour c ((expPeriod a).re - y)) := fun y => by
    rw [regIntegrand_div ha0 (fun h2 => by have := congrArg re h2; simp at this; linarith)]
    have : rotated (expPeriod a) (c + y * I) = contour c ((expPeriod a).re - y) := by
      unfold rotated contour; push_cast; linear_combination (y : ℂ) * I_sq
    rw [this]
  have eB : ∀ y : ℝ, regIntegrand a w ((c + (expPeriod a).im : ℝ) + y * I) / ((c + (expPeriod a).im : ℝ) + y * I - (expPeriod a).im)
      = exp (w * expPeriod a) * (exp (w * contour c (-y)) * expInv a (contour c (-y))) := fun y => by
    rw [regIntegrand_div ha0 (fun h2 => by have := congrArg re h2; simp at this; linarith)]
    have h2 : rotated (expPeriod a) ((c + (expPeriod a).im : ℝ) + y * I) = contour c (-y) + expPeriod a := by
      unfold rotated contour; push_cast; linear_combination (y : ℂ) * I_sq + hPe
    rw [h2]; unfold expInv
    rw [mul_add, mul_add, exp_add, exp_add, mul_expPeriod ha0, exp_two_pi_mul_I]; ring
  have hA : Integrable fun y : ℝ => regIntegrand a w (c + y * I) / (c + y * I - (expPeriod a).im) := by
    simp_rw [eA]; exact hint.comp_sub_left (expPeriod a).re
  have hB : Integrable fun y : ℝ =>
      regIntegrand a w ((c + (expPeriod a).im : ℝ) + y * I) / ((c + (expPeriod a).im : ℝ) + y * I - (expPeriod a).im) := by
    simp_rw [eB]; exact hint.comp_neg.const_mul _
  obtain ⟨B, hB0, hBb⟩ := strip_decay hg h0 h1
  have key := integral_vertical_sub_eq_residue hP (by linarith) (isOpen_regDomain a) (fun s h2 h3 => mem_regDomain hg h2 h3)
    (differentiableOn_regIntegrand ha0 w) hB0 hBb hA hB
  simp_rw [eA, eB] at key
  rw [integral_const_mul, integral_neg_eq_self (fun y => exp (w * contour c y) * expInv a (contour c y)),
    integral_sub_left_eq_self (fun y => exp (w * contour c y) * expInv a (contour c y)) volume (expPeriod a).re, regIntegrand_pole] at key
  have h5 : expPeriod a = -(2 * Real.pi / (a * I)) := by
    unfold expPeriod; field_simp; linear_combination I_sq
  generalize (∫ x, exp (w * contour c x) * expInv a (contour c x)) = faddeevIntegral at key ⊢
  generalize exp (w * expPeriod a) = e at key ⊢
  rw [h5]
  linear_combination -key

end Complex.Faddeev
