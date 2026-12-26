import QOU.Transcendental.MathlibExt.CompactSurface.Lift.ValAdd

/-!
# Homogeneous coordinates as local holomorphic lifts: `Val.const`

One step towards `lift_change`; see `Lift.lean`.

Archimedean step: T3 Val.const
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [IsManifold 𝓘(ℂ) 1 X]
  [CompactSpace X] [ConnectedSpace X]

theorem Val.const (x : X) (c : ℂ) : Val x (algebraMap ℂ _ c) c := .inl (sub_self _)

end CompactSurface
