import QOU.Transcendental.MathlibExt.CompactSurface.Lift.DerivRegularNeZero

/-!
# Homogeneous coordinates as local holomorphic lifts: `exists_isMin`

One step towards `lift_change`; see `Lift.lean`.

Archimedean step: T3 exists_isMin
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

/-- `zⱼ` has the smallest order at `x`. -/
def IsMin (z : Fin (n + 1) → Mero X) (x : X) (j : Fin (n + 1)) : Prop :=
  z j ≠ 0 ∧ ∀ i, z i ≠ 0 → ord x (z j) ≤ ord x (z i)

theorem exists_isMin {z : Fin (n + 1) → Mero X} (hz : z ≠ 0) (x : X) : ∃ j, IsMin z x j := by
  obtain ⟨i₀, hi₀⟩ := Function.ne_iff.1 hz
  obtain ⟨j, hj, h⟩ := Set.exists_min_image {i | z i ≠ 0} (fun i => ord x (z i))
    (Set.toFinite _) ⟨i₀, hi₀⟩
  exact ⟨j, hj, h⟩

end CompactSurface
