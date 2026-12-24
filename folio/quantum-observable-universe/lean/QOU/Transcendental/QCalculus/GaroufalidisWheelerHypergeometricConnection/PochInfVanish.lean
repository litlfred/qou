import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.PochInfSplit

/-!
# `GaroufalidisWheelerHypergeometricConnection`, step 41 of 61: `pochInf_vanish`

One archimedean step per module; the overview is in
`GaroufalidisWheelerHypergeometricConnection.lean`.

Archimedean step: T2 pochInf_vanish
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

/-- `(q^{−n}; q)_∞ = 0`: the two-sided series stops at `k = 0`. -/
theorem pochInf_vanish (hq0 : q ≠ 0) (hq : ‖q‖ < 1) (n : ℕ) : pochInf q (q * q ^ (-((n : ℤ) + 1))) = 0 := by
  rw [pochInf_split hq _ (n + 1), QOU.Core.QGammaTower.cPoch_succ]
  have : q * q ^ (-((n : ℤ) + 1)) * q ^ n = 1 := by
    rw [zpow_neg, zpow_add_one₀ hq0, zpow_natCast, mul_inv]
    have k1 := mul_inv_cancel₀ hq0; have k2 := mul_inv_cancel₀ (pow_ne_zero n hq0)
    linear_combination (q ^ n * (q ^ n)⁻¹) * k1 + k2
  rw [this, sub_self, mul_zero, zero_mul]

end QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection
