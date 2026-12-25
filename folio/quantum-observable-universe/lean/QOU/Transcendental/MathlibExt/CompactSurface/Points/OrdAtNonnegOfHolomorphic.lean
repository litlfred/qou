import QOU.Transcendental.MathlibExt.CompactSurface.Points.MerAtOfHolomorphic

/-!
# The order at a point is a discrete valuation: `ordAt_nonneg_of_holomorphic`

One step towards `ord_mem`; see `Points.lean`.

Archimedean step: T3 ordAt_nonneg_of_holomorphic
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [IsManifold 𝓘(ℂ) 1 X]

section local_

theorem ordAt_nonneg_of_holomorphic {f : X → ℂ} {x : X}
    (h : ∀ᶠ y in 𝓝 x, MDifferentiableAt 𝓘(ℂ) 𝓘(ℂ) f y) : 0 ≤ ordAt (chartAt ℂ x) f x :=
  (merAt_of_holomorphic h).meromorphicOrderAt_nonneg

end local_

end CompactSurface
