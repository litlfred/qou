/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.CoordCongr

set_option autoImplicit false

/-!
# Meromorphic functions on a Riemann surface, in the charts: `MeroAt.congr`

Archimedean step: T3 `MeroAt.congr`
-/

open Filter Topology

namespace RiemannSurfaceField

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]

theorem MeroAt.congr {p : X} {f g : X → ℂ} (hf : MeroAt f p) (h : f =ᶠ[𝓝[≠] p] g) : MeroAt g p :=
  MeromorphicAt.congr hf (coord_congr h)

end RiemannSurfaceField
