/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.OrderAtCongr

set_option autoImplicit false

/-!
# Meromorphic functions on a Riemann surface, in the charts: `orderAt_eq_top`

Archimedean step: T3 `orderAt_eq_top`
-/

open Filter Topology

namespace RiemannSurfaceField

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]

theorem orderAt_eq_top {p : X} {f : X → ℂ} : orderAt f p = ⊤ ↔ ∀ᶠ x in 𝓝[≠] p, f x = 0 :=
  meromorphicOrderAt_eq_top_iff.trans (eventually_coord (Q := fun w => w = 0))

end RiemannSurfaceField
