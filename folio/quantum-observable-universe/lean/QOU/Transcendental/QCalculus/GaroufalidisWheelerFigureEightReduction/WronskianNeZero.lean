import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightReduction.Defs

/-!
# `GaroufalidisWheelerFigureEightReduction`, step 1 of 8: `wronskian_ne_zero`

One archimedean step per module; the overview is in `GaroufalidisWheelerFigureEightReduction.lean`.

Archimedean step: T2 wronskian_ne_zero
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerFigureEight

open Complex Topology
open QOU.QCalculus.GaroufalidisWheelerSlash
open scoped MatrixGroups

/-- `V` is invertible off the lattice. -/
theorem wronskian_ne_zero {z τ : ℂ} (hτ : 0 < τ.im) (hz : OffLattice z τ) :
    g00 z τ * g01 (z + τ) τ - g01 z τ * g00 (z + τ) τ ≠ 0 := by
  rw [wronskian_V hτ hz]
  exact mul_ne_zero (neg_ne_zero.2 (inv_ne_zero (e_ne_zero _)))
    (pow_ne_zero _ (inv_ne_zero (e_ne_zero _)))

end QOU.QCalculus.GaroufalidisWheelerFigureEight
