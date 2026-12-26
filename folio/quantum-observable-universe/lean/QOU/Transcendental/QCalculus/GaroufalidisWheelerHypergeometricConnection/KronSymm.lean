import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.QuadrantSymm
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.KronSplit

/-!
# `GaroufalidisWheelerHypergeometricConnection`, step 25 of 61: `kron_symm`

One archimedean step per module; the overview is in
`GaroufalidisWheelerHypergeometricConnection.lean`.

Archimedean step: T2 kron_symm
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection

open Finset Filter Topology
open MathlibExt.QEulerSeries QOU.QCalculus.QPartialFractions
open MathlibExt.QPochhammerTheta (jacobiTheta jacobiThetaTerm jacobiTheta_div_q jacobiTheta_one qPochInf)
open QOU.Core.QGammaTower (cPoch)
open QOU.Core.QPochhammerThetaTerm (tri tri_sub_one)
open QOU.QCalculus.GaroufalidisWheelerSlash (e e_add e_ne_zero)
open QOU.QCalculus.GaroufalidisWheelerConnection (differentiable_e pochInf_eq_zero theta_diff
  theta_product theta_shift)
open QOU.QCalculus.GaroufalidisWheelerHypergeometric

variable {q : ℂ}

/-- The Kronecker series is symmetric in `A` and `t`. -/
theorem kron_symm (hq0 : q ≠ 0) (hq : ‖q‖ < 1) {A t : ℂ} (hA1 : ‖q‖ < ‖A‖) (hA2 : ‖A‖ < 1) (h1 : ‖q‖ < ‖t‖)
    (h2 : ‖t‖ < 1) : ∑' s : ℤ, t ^ s * (1 - A * q ^ s)⁻¹ = ∑' s : ℤ, A ^ s * (1 - t * q ^ s)⁻¹ := by
  have lt : ∀ {z : ℂ}, ‖q‖ < ‖z‖ → ‖q / z‖ < 1 := fun h => by
    rw [norm_div, div_lt_one ((norm_nonneg _).trans_lt h)]; exact h
  rw [kron_split hq0 hq hA1 hA2 h1 h2, kron_split hq0 hq h1 h2 hA1 hA2, (quadrant_symm hq h2 hA2).2,
    (quadrant_symm hq (lt h1) (lt hA1)).2, mul_comm t A]

end QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection
