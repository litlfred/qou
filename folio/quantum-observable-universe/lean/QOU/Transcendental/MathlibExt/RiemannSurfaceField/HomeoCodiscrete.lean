/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.HomeoPunctured

set_option autoImplicit false

/-!
# Biholomorphic maps and the field of meromorphic functions: `homeo_codiscrete`

Archimedean step: T3 `homeo_codiscrete`
-/

open Filter Topology RiemannRoch

open scoped Manifold

namespace RiemannSurfaceField

section pull

variable {X Y : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] [TopologicalSpace Y] [ChartedSpace ℂ Y]

omit [ChartedSpace ℂ X] [ChartedSpace ℂ Y] in
theorem homeo_codiscrete (φ : X ≃ₜ Y) : Tendsto φ (codiscrete X) (codiscrete Y) := fun _ hs =>
  eventually_codiscrete.2 fun p => (homeo_punctured φ p).eventually (eventually_codiscrete.1 hs (φ p))

end pull

end RiemannSurfaceField
