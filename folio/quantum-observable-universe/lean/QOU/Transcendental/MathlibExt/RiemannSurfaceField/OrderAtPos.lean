/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.OrderAtNonneg

set_option autoImplicit false

/-!
# Orders of meromorphic functions on a compact Riemann surface: `orderAt_pos`

Archimedean step: T3 `orderAt_pos`
-/

open Filter Topology

open scoped Manifold

namespace RiemannSurfaceField

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]

theorem orderAt_pos {f : X → ℂ} {p : X} (hf : MeroAt f p) : 0 < orderAt f p ↔ Tendsto f (𝓝[≠] p) (𝓝 0) :=
  (tendsto_zero_iff_meromorphicOrderAt_pos hf).symm.trans tendsto_coord

end RiemannSurfaceField
