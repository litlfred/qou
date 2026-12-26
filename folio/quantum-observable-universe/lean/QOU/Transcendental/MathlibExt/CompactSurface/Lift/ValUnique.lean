import QOU.Transcendental.MathlibExt.CompactSurface.PointMap
import QOU.Transcendental.MathlibExt.CompactSurface.Differential
import QOU.MathlibExt.RiemannHurwitz.QuarticPoints

/-!
# Homogeneous coordinates as local holomorphic lifts: `Val.unique`

One step towards `lift_change`; see `Lift.lean`.

Archimedean step: T3 Val.unique
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [IsManifold 𝓘(ℂ) 1 X]
  [CompactSpace X] [ConnectedSpace X]

/-- `F` has the value `c` at `x`. -/
def Val (x : X) (F : Mero X) (c : ℂ) : Prop := Near (ord x) 1 (F - algebraMap ℂ _ c)

theorem Val.unique {x : X} {F : Mero X} {c d : ℂ} (h : Val x F c) (h' : Val x F d) : c = d :=
  Near.value_unique (ord_mem x).1 (ord_mem x).2.2 h h'

end CompactSurface
