import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.PochInfSplit

/-!
# `GaroufalidisWheelerHypergeometricConnection`, step 52 of 61: `factor_ne`

One archimedean step per module; the overview is in
`GaroufalidisWheelerHypergeometricConnection.lean`.

Archimedean step: T2 factor_ne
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

/-- If `(y; q)_∞ ≠ 0`, then no factor `1 − y q^m` vanishes. -/
theorem factor_ne {q y : ℂ} (hq : ‖q‖ < 1) (h : pochInf q y ≠ 0) (m : ℕ) : 1 - y * q ^ m ≠ 0 := by
  intro h0
  apply h
  rw [pochInf_split hq y (m + 1), QOU.Core.QGammaTower.cPoch_succ, h0, mul_zero, zero_mul]

end QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection
