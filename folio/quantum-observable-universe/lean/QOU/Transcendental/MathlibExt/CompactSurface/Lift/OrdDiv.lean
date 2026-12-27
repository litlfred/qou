import QOU.Transcendental.MathlibExt.CompactSurface.Lift.ExistsIsMin

/-!
# Homogeneous coordinates as local holomorphic lifts: `ord_div`

One step towards `lift_change`; see `Lift.lean`.

Archimedean step: T3 ord_div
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

theorem ord_div (x : X) {F G : Mero X} (hF : F ≠ 0) (hG : G ≠ 0) :
    ord x (F / G) = ord x F - ord x G := by
  rw [div_eq_mul_inv, (ord_mem x).1.mul _ _ hF (inv_ne_zero hG), (ord_mem x).1.inv hG]; ring

end CompactSurface
