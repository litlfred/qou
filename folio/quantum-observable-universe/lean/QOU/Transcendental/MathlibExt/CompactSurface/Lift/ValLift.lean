import QOU.Transcendental.MathlibExt.CompactSurface.Lift.IsMinNonneg

/-!
# Homogeneous coordinates as local holomorphic lifts: `val_lift`

One step towards `lift_change`; see `Lift.lean`.

Archimedean step: T3 val_lift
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

/-- The lift, with a choice `j` of the smallest coordinate at every point. -/
noncomputable def lift (z : Fin (n + 1) → Mero X) (j : X → Fin (n + 1)) (x₀ y : X) :
    Fin (n + 1) → ℂ := fun i => regular (z i / z (j x₀)) y

variable {z : Fin (n + 1) → Mero X} {j : X → Fin (n + 1)} (hj : ∀ x, IsMin z x (j x))

include hj

theorem val_lift (x : X) (i : Fin (n + 1)) : Val x (z i / z (j x)) (lift z j x x i) :=
  val_regular ((hj x).nonneg i)

end CompactSurface
