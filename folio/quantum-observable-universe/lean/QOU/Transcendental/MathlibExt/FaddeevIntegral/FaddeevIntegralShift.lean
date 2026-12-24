/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.LineBelowNe
import QOU.Transcendental.MathlibExt.FaddeevIntegral.KernelFamilyIntegrable
import QOU.Transcendental.MathlibExt.FaddeevIntegral.KernelFamilyFaddeev

/-!
# Shifting `w` by `b` cancels one factor of the denominator

Archimedean step: T3 `faddeevIntegral_shift`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {c : ℝ} {b w : ℂ}

/-- Shifting `w` by `b` cancels one factor of the denominator. -/
theorem faddeevIntegral_shift (hg : LineBelow c b) (hg' : LineBelow c b⁻¹) (h0 : 0 < w.re) (h1 : w.re < b⁻¹.re) :
    faddeevIntegral c b (w + b) - faddeevIntegral c b w = singleIntegral c b⁻¹ w := by
  have hr := hg.2.1
  unfold faddeevIntegral singleIntegral
  rw [← integral_sub]
  · congr 1; ext x
    have h2 : exp (b * contour c x) - 1 ≠ 0 := hg.ne x
    have h3 : (exp (b * contour c x) - 1) * expInv b (contour c x) = 1 := mul_inv_cancel₀ h2
    rw [add_mul, exp_add]
    linear_combination (exp (w * contour c x) * expInv b⁻¹ (contour c x) * (contour c x)⁻¹) * h3
  · exact (kernelFamily_faddeev hg hg').integrable c (by rw [add_re]; linarith) (by rw [add_re]; linarith)
  · exact (kernelFamily_faddeev hg hg').integrable c h0 (by linarith)

end Complex.Faddeev
