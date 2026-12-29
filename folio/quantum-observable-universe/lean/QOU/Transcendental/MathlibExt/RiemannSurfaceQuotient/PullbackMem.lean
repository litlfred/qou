/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.RiemannSurfaceQuotient.CoeffPullback
import QOU.Transcendental.MathlibExt.CompactSurface.Differential.CoeffAnalytic

set_option autoImplicit false

/-!
# The pullback of a holomorphic form is holomorphic

Archimedean step: T3 `pullback_mem`
-/

open Filter Topology

open scoped Manifold

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace RiemannSurfaceField

variable {X Y : CompactRiemannSurface}

theorem pullback_mem {q : X.X → Y.X} (hq : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) q) {η : ∀ y : Y.X, TangentSpace 𝓘(ℂ) y →L[ℂ] ℂ}
    (hη : η ∈ holomorphicForms Y) : pullback q η ∈ holomorphicForms X := by
  intro x₀ u hu
  refine DifferentiableAt.differentiableWithinAt ?_
  set y₀ := q ((chartAt ℂ x₀).symm u) with hy₀
  let C : ℂ → ℂ := fun z => chartAt ℂ y₀ (q ((chartAt ℂ x₀).symm z))
  have hqS : ContinuousAt (fun z => q ((chartAt ℂ x₀).symm z)) u := (hq _).continuousAt.comp ((chartAt ℂ x₀).continuousAt_symm hu)
  have h1 : ∀ᶠ z in 𝓝 u, z ∈ (chartAt ℂ x₀).target ∧ q ((chartAt ℂ x₀).symm z) ∈ (chartAt ℂ y₀).source :=
    Eventually.and ((chartAt ℂ x₀).open_target.mem_nhds hu)
      (hqS.eventually ((chartAt ℂ y₀).open_source.mem_nhds (mem_chart_source ℂ y₀)))
  have hC : AnalyticAt ℂ C u :=
    Complex.analyticAt_iff_eventually_differentiableAt.2 (h1.mono fun z hz => (coeff_pullback hq η hz.1 hz.2).1)
  have h2 : coeff X (pullback q η) x₀ =ᶠ[𝓝 u] fun z => coeff Y η y₀ (C z) * deriv C z :=
    h1.mono fun z hz => (coeff_pullback hq η hz.1 hz.2).2
  refine DifferentiableAt.congr_of_eventuallyEq ?_ h2
  have h3 := (CompactSurface.coeff_analytic hη y₀ ((chartAt ℂ y₀).map_source (mem_chart_source ℂ y₀))).differentiableAt
  exact (DifferentiableAt.comp u h3 hC.differentiableAt).mul hC.deriv.differentiableAt

end RiemannSurfaceField
