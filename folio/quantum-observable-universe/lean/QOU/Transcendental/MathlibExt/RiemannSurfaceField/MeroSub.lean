/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.MeroConst

set_option autoImplicit false

/-!
# Orders of meromorphic functions on a compact Riemann surface: `mero_sub`

Archimedean step: T3 `mero_sub`
-/

open Filter Topology

open scoped Manifold

namespace RiemannSurfaceField

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]

theorem mero_sub {f g : X → ℂ} {p : X} (hf : MeroAt f p) (hg : MeroAt g p) : MeroAt (f - g) p := MeromorphicAt.sub hf hg

end RiemannSurfaceField
