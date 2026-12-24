/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.MapChart

set_option autoImplicit false

/-!
# Meromorphic functions on a Riemann surface, in the charts: `punctured_neBot`

Archimedean step: T3 `punctured_neBot`
-/

open Filter Topology

namespace RiemannSurfaceField

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]

theorem punctured_neBot (p : X) : (𝓝[≠] p).NeBot := by
  have : (map (chartAt ℂ p) (𝓝[≠] p)).NeBot := by rw [map_chart]; infer_instance
  exact map_neBot_iff _ |>.1 this

end RiemannSurfaceField
