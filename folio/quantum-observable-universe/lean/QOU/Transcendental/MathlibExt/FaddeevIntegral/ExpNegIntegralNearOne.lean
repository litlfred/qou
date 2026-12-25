/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.LineBelowEventually
import QOU.Transcendental.MathlibExt.FaddeevIntegral.KernelFamilyNormLe
import QOU.Transcendental.MathlibExt.FaddeevIntegral.KernelFamilyFaddeev

/-!
# The function tends to `1` upwards, uniformly in closed substrips

Archimedean step: T3 `expNegIntegral_near_one`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {c : ℝ} {b w : ℂ}

/-- The function tends to `1` upwards, uniformly in closed substrips. -/
theorem expNegIntegral_near_one (hg : LineBelow c b) (hg' : LineBelow c b⁻¹) : ∀ δ > 0, ∀ ε > 0, ∃ Y : ℝ, ∀ w : ℂ, δ ≤ w.re →
    w.re + δ ≤ b.re + b⁻¹.re → Y ≤ w.im → ‖expNegIntegral c b w - 1‖ < ε := by
  intro δ hδ ε hε
  obtain ⟨C, hC⟩ := (kernelFamily_faddeev hg hg').norm_le c hδ
  obtain ⟨η, hη, hηε⟩ := Metric.continuousAt_iff.1 (continuous_exp.continuousAt (x := (0:ℂ))) ε hε
  have h2 : Tendsto (fun y : ℝ => C * Real.exp (-(y * c))) atTop (𝓝 0) := by
    simpa using (Real.tendsto_exp_neg_atTop_nhds_zero.comp (tendsto_id.atTop_mul_const hg.1)).const_mul C
  obtain ⟨Y, hY⟩ := eventually_atTop.1 (h2.eventually (gt_mem_nhds hη))
  refine ⟨Y, fun w h3 h4 h5 => ?_⟩
  have h6 : ‖faddeevIntegral c b w‖ < η := (hC w h3 h4).trans_lt (hY _ h5)
  have := @hηε (-faddeevIntegral c b w) (by simpa using h6)
  rwa [exp_zero, dist_eq_norm] at this

end Complex.Faddeev
