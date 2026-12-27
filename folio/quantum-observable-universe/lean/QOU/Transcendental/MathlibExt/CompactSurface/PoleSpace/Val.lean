import QOU.Transcendental.MathlibExt.CompactSurface.Values

/-!
# Functions with a bounded pole at one point: `val`

One step towards `exists_clear`; see `PoleSpace.lean`.

Archimedean step: T3 val
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology RiemannRoch Polynomial
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [IsManifold 𝓘(ℂ) 1 X]
  [CompactSpace X] [ConnectedSpace X]

theorem val (x : X) : IsNormVal (ord x : Mero X → ℤ) := (ord_mem x).1

end CompactSurface
