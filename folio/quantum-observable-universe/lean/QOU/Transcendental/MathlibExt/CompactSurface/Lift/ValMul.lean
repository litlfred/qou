import QOU.Transcendental.MathlibExt.CompactSurface.Lift.ValUnique

/-!
# Homogeneous coordinates as local holomorphic lifts: `Val.mul`

One step towards `lift_change`; see `Lift.lean`.

Archimedean step: T3 Val.mul
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [IsManifold 𝓘(ℂ) 1 X]
  [CompactSpace X] [ConnectedSpace X]

theorem Val.mul {x : X} {F G : Mero X} {c d : ℂ} (h : Val x F c) (h' : Val x G d) :
    Val x (F * G) (c * d) :=
  KleinFourQuartic.value_mul (ord_mem x).1 (ord_mem x).2.2 h h'

end CompactSurface
