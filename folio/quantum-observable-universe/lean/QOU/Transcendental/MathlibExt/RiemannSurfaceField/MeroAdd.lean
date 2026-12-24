/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.MeroMul

set_option autoImplicit false

/-!
# Orders of meromorphic functions on a compact Riemann surface: `mero_add`

Archimedean step: T3 `mero_add`
-/

open Filter Topology

open scoped Manifold

namespace RiemannSurfaceField

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]

theorem mero_add {f g : X → ℂ} {p : X} (hf : MeroAt f p) (hg : MeroAt g p) :
    min (orderAt f p) (orderAt g p) ≤ orderAt (f + g) p :=
  meromorphicOrderAt_add hf hg

end RiemannSurfaceField
