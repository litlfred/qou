/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.MeroSub

set_option autoImplicit false

/-!
# Orders of meromorphic functions on a compact Riemann surface: `mero_mul`

Archimedean step: T3 `mero_mul`
-/

open Filter Topology

open scoped Manifold

namespace RiemannSurfaceField

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]

theorem mero_mul {f g : X → ℂ} {p : X} (hf : MeroAt f p) (hg : MeroAt g p) : orderAt (f * g) p = orderAt f p + orderAt g p :=
  meromorphicOrderAt_mul hf hg

end RiemannSurfaceField
