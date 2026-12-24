import QOU.Transcendental.MathlibExt.CompactSurface.Lift.ValConst

/-!
# Homogeneous coordinates as local holomorphic lifts: `val_regular`

One step towards `lift_change`; see `Lift.lean`.

Archimedean step: T3 val_regular
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [IsManifold 𝓘(ℂ) 1 X]
  [CompactSpace X] [ConnectedSpace X]

theorem val_regular {F : Mero X} {x : X} (h : 0 ≤ ord x F) : Val x F (regular F x) :=
  near_regular h

end CompactSurface
