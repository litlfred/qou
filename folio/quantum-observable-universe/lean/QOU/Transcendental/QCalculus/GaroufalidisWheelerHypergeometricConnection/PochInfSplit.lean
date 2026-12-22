import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.Defs

/-!
# `GaroufalidisWheelerHypergeometricConnection`, step 40 of 61: `pochInf_split`

One archimedean step per module; the overview is in
`GaroufalidisWheelerHypergeometricConnection.lean`.

Archimedean step: T2 pochInf_split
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

/-- `(y; q)_∞ = (y; q)_k (y q^k; q)_∞`. -/
theorem pochInf_split (hq : ‖q‖ < 1) (y : ℂ) (k : ℕ) : pochInf q y = cPoch q y k * pochInf q (y * q ^ k) := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [ih, pochInf_shift hq (y * q ^ k), QOU.Core.QGammaTower.cPoch_succ, pow_succ, mul_assoc y]; ring

end QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection
