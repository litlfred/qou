import QOU.Transcendental.MathlibExt.CompactSurface.Lift.ValSum

/-!
# Homogeneous coordinates as local holomorphic lifts: `eventually_ord_nonneg`

One step towards `lift_change`; see `Lift.lean`.

Archimedean step: T3 eventually_ord_nonneg
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [IsManifold 𝓘(ℂ) 1 X]
  [CompactSpace X] [ConnectedSpace X]

/-- The condition `0 ≤ ord F` is open. -/
theorem eventually_ord_nonneg {F : Mero X} {x : X} (h : 0 ≤ ord x F) :
    ∀ᶠ y in 𝓝 x, 0 ≤ ord y F := by
  by_cases h0 : F = 0
  · exact Eventually.of_forall fun y => by rw [h0, ord_zero]
  filter_upwards [eventually_nhdsWithin_iff.1 (eventually_ord_eq_zero h0 x)] with y hy
  by_cases hyx : y = x
  · rw [hyx]; exact h
  · exact (hy hyx).ge

end CompactSurface
