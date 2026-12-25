import QOU.Transcendental.MathlibExt.CompactSurface.Lift.LiftNeZero

/-!
# Homogeneous coordinates as local holomorphic lifts: `val_comb`

One step towards `lift_change`; see `Lift.lean`.

Archimedean step: T3 val_comb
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

/-- A combination of the coordinates. -/
theorem val_comb (x : X) (a : Fin (n + 1) → ℂ) :
    Val x ((∑ i, a i • z i) / z (j x)) (∑ i, a i * lift z j x x i) := by
  have h : (∑ i, a i • z i) / z (j x) = ∑ i, algebraMap ℂ _ (a i) * (z i / z (j x)) := by
    rw [Finset.sum_div]
    exact Finset.sum_congr rfl fun i _ => by rw [Algebra.smul_def, mul_div_assoc]
  rw [h]
  exact Val.sum _ fun i => (Val.const x (a i)).mul (val_lift hj x i)

end CompactSurface
