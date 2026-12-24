/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.OrderAtPos

set_option autoImplicit false

/-!
# Orders of meromorphic functions on a compact Riemann surface: `orderAt_eq_zero`

Archimedean step: T3 `orderAt_eq_zero`
-/

open Filter Topology

open scoped Manifold

namespace RiemannSurfaceField

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]

theorem orderAt_eq_zero {f : X → ℂ} {p : X} (hf : MeroAt f p) {c : ℂ} (hc : c ≠ 0) (h : Tendsto f (𝓝[≠] p) (𝓝 c)) :
    orderAt f p = 0 :=
  (tendsto_ne_zero_iff_meromorphicOrderAt_eq_zero hf).1 ⟨c, hc, tendsto_coord.2 h⟩

end RiemannSurfaceField
