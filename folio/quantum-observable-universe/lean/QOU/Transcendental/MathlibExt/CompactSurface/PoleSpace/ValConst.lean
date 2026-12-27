import QOU.Transcendental.MathlibExt.CompactSurface.PoleSpace.Val

/-!
# Functions with a bounded pole at one point: `val_const`

One step towards `exists_clear`; see `PoleSpace.lean`.

Archimedean step: T3 val_const
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology RiemannRoch Polynomial
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [IsManifold 𝓘(ℂ) 1 X]
  [CompactSpace X] [ConnectedSpace X]

theorem val_const (x : X) (c : ℂ) (hc : c ≠ 0) : ord x (algebraMap ℂ (Mero X) c) = 0 :=
  ord_algebraMap x hc

end CompactSurface
