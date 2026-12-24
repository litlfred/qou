/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.MeroAtCongr

set_option autoImplicit false

/-!
# Meromorphic functions on a Riemann surface, in the charts: `orderAt_congr`

Archimedean step: T3 `orderAt_congr`
-/

open Filter Topology

namespace RiemannSurfaceField

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]

theorem orderAt_congr {p : X} {f g : X → ℂ} (h : f =ᶠ[𝓝[≠] p] g) : orderAt f p = orderAt g p :=
  meromorphicOrderAt_congr (coord_congr h)

end RiemannSurfaceField
