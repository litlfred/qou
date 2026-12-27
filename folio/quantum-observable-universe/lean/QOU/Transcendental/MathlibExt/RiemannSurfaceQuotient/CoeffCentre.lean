/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.CompactSurface.ChartDerivative.CoeffEq

set_option autoImplicit false

/-!
# The coefficient of a form at the centre of a chart

At the point `p`, in the chart at `p`, the coefficient of a form `ω` is its value `ω p 1`.

Archimedean step: T3 `coeff_centre`
-/

open Filter Topology

open scoped Manifold

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace RiemannSurfaceField

variable {X : CompactRiemannSurface}

theorem coeff_centre (ω : ∀ x : X.X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ) (p : X.X) :
    coeff X ω p (chartAt ℂ p p) = (ω p : ℂ →L[ℂ] ℂ) (1 : ℂ) := by
  have hu : chartAt ℂ p p ∈ (chartAt ℂ p).target := (chartAt ℂ p).map_source (mem_chart_source ℂ p)
  have hp : (chartAt ℂ p).symm (chartAt ℂ p p) = p := (chartAt ℂ p).left_inv (mem_chart_source ℂ p)
  have h1 : CompactSurface.change X p p =ᶠ[𝓝 (chartAt ℂ p p)] id := by
    filter_upwards [(chartAt ℂ p).open_target.mem_nhds hu] with z hz
    exact (chartAt ℂ p).right_inv hz
  rw [CompactSurface.coeff_eq ω hu, hp, h1.deriv_eq, deriv_id, one_mul]

end RiemannSurfaceField
