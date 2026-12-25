/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ContinuousContour
import QOU.Transcendental.MathlibExt.FaddeevIntegral.LineBelowEventually
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExpInvBound
import QOU.Transcendental.MathlibExt.FaddeevIntegral.NormInvContourLe
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ContinuousExpInv
import QOU.Transcendental.MathlibExt.FaddeevIntegral.DifferentiableAtExpInv

/-!
# The kernel `1/((e^{at}-1)t)`

Archimedean step: T3 `kernelFamily_expInv_div`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {c : ℝ} {a b : ℂ}

/-- The kernel `1/((e^{at}-1)t)`. -/
theorem kernelFamily_expInv_div {c : ℝ} {a : ℂ} (h : LineBelow c a) : KernelFamily (fun a x => expInv a (contour c x) * (contour c x)⁻¹) re a where
  cont := h.eventually.mono fun _ h => (continuous_expInv h).mul ((continuous_contour c).inv₀ (contour_ne_zero h.1))
  diff := h.eventually.mono fun _ h x => (differentiableAt_expInv h x).mul_const _
  bound := by
    obtain ⟨κ, hκ, hb⟩ := expInv_bound h
    have hc := h.1
    refine ⟨κ * c⁻¹, by positivity, hb.mono fun b hb x => ?_⟩
    have h1 := norm_inv_contour_le hc x
    rw [norm_mul]
    refine ⟨by gcongr; exact (hb x).1, ?_⟩
    calc _ ≤ κ * Real.exp (-(b.re * x)) * c⁻¹ := by gcongr; exact (hb x).2
      _ = _ := by ring
  rho := continuous_re.continuousAt

end Complex.Faddeev
