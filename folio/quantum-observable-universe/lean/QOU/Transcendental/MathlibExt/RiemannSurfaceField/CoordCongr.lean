/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.TendstoCoord

set_option autoImplicit false

/-!
# Meromorphic functions on a Riemann surface, in the charts: `coord_congr`

Archimedean step: T3 `coord_congr`
-/

open Filter Topology

namespace RiemannSurfaceField

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]

theorem coord_congr {p : X} {f g : X → ℂ} (h : f =ᶠ[𝓝[≠] p] g) : coordFun p f =ᶠ[𝓝[≠] (chartAt ℂ p p)] coordFun p g := by
  have h1 : ∀ᶠ x in 𝓝[≠] p, (f - g) x = 0 := h.mono fun x hx => sub_eq_zero.2 hx
  exact (eventually_coord (Q := fun w => w = 0) (f := f - g) |>.2 h1).mono fun z hz => sub_eq_zero.1 hz

end RiemannSurfaceField
