/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.EventuallyCoord

set_option autoImplicit false

/-!
# Meromorphic functions on a Riemann surface, in the charts: `tendsto_coord`

Archimedean step: T3 `tendsto_coord`
-/

open Filter Topology

namespace RiemannSurfaceField

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]

theorem tendsto_coord {p : X} {f : X → ℂ} {l : Filter ℂ} :
    Tendsto (coordFun p f) (𝓝[≠] (chartAt ℂ p p)) l ↔ Tendsto f (𝓝[≠] p) l := by
  rw [← map_chart, tendsto_map'_iff]
  exact tendsto_congr' (nhdsWithin_le_nhds (coordFun_chart p f))

end RiemannSurfaceField
