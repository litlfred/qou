/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ContinuousContour
import QOU.Transcendental.MathlibExt.FaddeevIntegral.KernelFamilyNear

/-!
# The integral converges in the strip

Archimedean step: T3 `KernelFamily.integrable`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {c : ℝ} {b₀ w₀ : ℂ} {H : ℂ → ℝ → ℂ} {ρ : ℂ → ℝ}

/-- The integral converges in the strip. -/
theorem KernelFamily.integrable (F : KernelFamily H ρ b₀) (c : ℝ) (h0 : 0 < w₀.re) (h1 : w₀.re < ρ b₀) :
    Integrable fun x => exp (w₀ * contour c x) * H b₀ x := by
  obtain ⟨ε, hε, C, hC⟩ := F.near c h0 h1
  obtain ⟨h2, -, h3⟩ := hC.self_of_nhds
  exact ((RamanujanMaster.integrable_exp_neg_mul_abs hε).const_mul C).mono'
    (Continuous.aestronglyMeasurable (by have := continuous_contour c; fun_prop)) (Eventually.of_forall h3)

end Complex.Faddeev
