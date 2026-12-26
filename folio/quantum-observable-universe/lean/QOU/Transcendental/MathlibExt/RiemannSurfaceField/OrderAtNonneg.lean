/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.MeroAdd

set_option autoImplicit false

/-!
# Orders of meromorphic functions on a compact Riemann surface: `orderAt_nonneg`

Archimedean step: T3 `orderAt_nonneg`
-/

open Filter Topology

open scoped Manifold

namespace RiemannSurfaceField

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]

theorem orderAt_nonneg {f : X → ℂ} {p : X} (hf : MeroAt f p) : 0 ≤ orderAt f p ↔ ∃ c, Tendsto f (𝓝[≠] p) (𝓝 c) :=
  (tendsto_nhds_iff_meromorphicOrderAt_nonneg hf).symm.trans (exists_congr fun _ => tendsto_coord)

end RiemannSurfaceField
