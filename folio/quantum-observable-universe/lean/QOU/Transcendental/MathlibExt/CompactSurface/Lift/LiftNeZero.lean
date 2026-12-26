import QOU.Transcendental.MathlibExt.CompactSurface.Lift.LiftSelf

/-!
# Homogeneous coordinates as local holomorphic lifts: `lift_ne_zero`

One step towards `lift_change`; see `Lift.lean`.

Archimedean step: T3 lift_ne_zero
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

theorem lift_ne_zero (x : X) : lift z j x x ≠ 0 := fun h => by
  have := lift_self hj x
  rw [h] at this
  exact zero_ne_one this

end CompactSurface
