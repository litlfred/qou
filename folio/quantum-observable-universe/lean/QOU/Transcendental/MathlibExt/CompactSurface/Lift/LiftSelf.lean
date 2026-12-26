import QOU.Transcendental.MathlibExt.CompactSurface.Lift.ValLift

/-!
# Homogeneous coordinates as local holomorphic lifts: `lift_self`

One step towards `lift_change`; see `Lift.lean`.

Archimedean step: T3 lift_self
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [IsManifold 𝓘(ℂ) 1 X]
  [CompactSpace X] [ConnectedSpace X]
variable {n : ℕ}
variable {z : Fin (n + 1) → Mero X} {j : X → Fin (n + 1)} (hj : ∀ x, IsMin z x (j x))
include hj

theorem lift_self (x : X) : lift z j x x (j x) = 1 := by
  refine (val_lift hj x (j x)).unique ?_
  have := Val.const x 1
  rwa [map_one, ← div_self (hj x).1] at this

end CompactSurface
