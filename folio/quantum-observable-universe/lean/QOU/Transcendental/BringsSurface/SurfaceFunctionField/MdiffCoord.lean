/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.BringsSurface.SurfaceFunctionField.AevalOfMap

set_option autoImplicit false

/-!
# The meromorphic functions on a projective curve: `mdiff_coord`

Archimedean step: T3 `mdiff_coord`
-/

open Filter Topology RiemannRoch MvPolynomial

open scoped Manifold ContDiff

namespace RiemannSurfaceField

section curve

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

variable (X : CompactRiemannSurface)

instance : IsManifold 𝓘(ℂ) 1 X.X := IsManifold.of_le (n := ∞) (by simp)

theorem mdiff_coord {f : X.X → ℂ} {p : X.X} (hf : ∀ᶠ x in 𝓝 p, MDifferentiableAt 𝓘(ℂ) 𝓘(ℂ) f x) :
    AnalyticAt ℂ (coordFun p f) (chartAt ℂ p p) := by
  refine Complex.analyticAt_iff_eventually_differentiableAt.2 ?_
  have ht := mem_chart_target ℂ p
  have h1 : Tendsto (chartAt ℂ p).symm (𝓝 (chartAt ℂ p p)) (𝓝 p) := by
    have := ((chartAt ℂ p).continuousAt_symm ht).tendsto
    rwa [(chartAt ℂ p).left_inv (mem_chart_source ℂ p)] at this
  filter_upwards [h1.eventually hf, (chartAt ℂ p).open_target.mem_nhds ht] with z hz hs
  exact mdifferentiableAt_iff_differentiableAt.1
    (hz.comp z (mdifferentiableAt_atlas_symm (I := 𝓘(ℂ)) (chart_mem_atlas ℂ p) hs))

end curve

end RiemannSurfaceField
