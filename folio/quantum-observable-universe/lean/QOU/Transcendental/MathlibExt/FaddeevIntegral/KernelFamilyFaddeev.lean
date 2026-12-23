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
# The kernel `1/((e^{bt}-1)(e^{t/b}-1)t)`

Archimedean step: T3 `kernelFamily_faddeev`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {c : ℝ} {a b : ℂ}

/-- The kernel `1/((e^{bt}-1)(e^{t/b}-1)t)`. -/
theorem kernelFamily_faddeev {c : ℝ} {b : ℂ} (h : LineBelow c b) (h' : LineBelow c b⁻¹) :
    KernelFamily (fun b x => expInv b (contour c x) * expInv b⁻¹ (contour c x) * (contour c x)⁻¹) (fun b => b.re + b⁻¹.re) b := by
  have hb0 : b ≠ 0 := by rintro rfl; simpa using h.2.1
  have hi : Tendsto (fun b : ℂ => b⁻¹) (𝓝 b) (𝓝 b⁻¹) := (continuousAt_inv₀ hb0).tendsto
  have h2 := hi.eventually h'.eventually
  have hne : ∀ᶠ b in 𝓝 b, b ≠ 0 := isOpen_ne.mem_nhds hb0
  refine ⟨?_, ?_, ?_, ?_⟩
  · filter_upwards [h.eventually, h2] with b h1 h2
    exact ((continuous_expInv h1).mul (continuous_expInv h2)).mul ((continuous_contour c).inv₀ (contour_ne_zero h.1))
  · filter_upwards [h.eventually, h2, hne] with b h1 h2 h3 x
    exact ((differentiableAt_expInv h1 x).mul (DifferentiableAt.comp (g := fun a => expInv a (contour c x)) (f := fun b => b⁻¹) b
      (differentiableAt_expInv h2 x) (differentiableAt_inv h3))).mul_const _
  · obtain ⟨κ, hκ, hb⟩ := expInv_bound h
    obtain ⟨κ', hκ', hb'⟩ := expInv_bound h'
    have hc := h.1
    refine ⟨κ * κ' * c⁻¹, by positivity, ?_⟩
    filter_upwards [hb, hi.eventually hb'] with b h1 h2 x
    have h3 := norm_inv_contour_le hc x
    rw [norm_mul, norm_mul]
    refine ⟨by gcongr; exacts [(h1 x).1, (h2 x).1], ?_⟩
    calc _ ≤ (κ * Real.exp (-(b.re * x))) * (κ' * Real.exp (-(b⁻¹.re * x))) * c⁻¹ := by
          gcongr; exacts [(h1 x).2, (h2 x).2]
      _ = κ * κ' * c⁻¹ * Real.exp (-(b.re * x) + -(b⁻¹.re * x)) := by rw [Real.exp_add]; ring
      _ = _ := by congr 2; ring
  · exact (continuous_re.continuousAt).add (continuous_re.continuousAt.comp (continuousAt_inv₀ hb0))

end Complex.Faddeev
