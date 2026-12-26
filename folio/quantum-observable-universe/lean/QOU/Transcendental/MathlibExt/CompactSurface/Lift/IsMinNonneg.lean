import QOU.Transcendental.MathlibExt.CompactSurface.Lift.OrdDiv

/-!
# Homogeneous coordinates as local holomorphic lifts: `IsMin.nonneg`

One step towards `lift_change`; see `Lift.lean`.

Archimedean step: T3 IsMin.nonneg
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

theorem IsMin.nonneg {z : Fin (n + 1) → Mero X} {x : X} {j : Fin (n + 1)} (h : IsMin z x j)
    (i : Fin (n + 1)) : 0 ≤ ord x (z i / z j) := by
  by_cases h0 : z i = 0
  · rw [h0, zero_div, ord_zero]
  · rw [ord_div x h0 h.1]; exact sub_nonneg.2 (h.2 i h0)

end CompactSurface
