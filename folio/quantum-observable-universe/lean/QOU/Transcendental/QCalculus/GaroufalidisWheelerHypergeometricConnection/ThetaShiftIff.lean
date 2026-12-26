import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.Defs

/-!
# `GaroufalidisWheelerHypergeometricConnection`, step 53 of 61: `theta_shift_iff`

One archimedean step per module; the overview is in
`GaroufalidisWheelerHypergeometricConnection.lean`.

Archimedean step: T2 theta_shift_iff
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

/-- The zeros of the theta function are invariant under multiplication by powers of `q`. -/
theorem theta_shift_iff {q y : ℂ} (hq0 : q ≠ 0) (hq : ‖q‖ < 1) (hy : y ≠ 0) (i : ℕ) :
    jacobiTheta (y * q ^ i) q = 0 ↔ jacobiTheta y q = 0 := by
  induction i with
  | zero => simp
  | succ i ih =>
    have h := mul_ne_zero hy (pow_ne_zero i hq0)
    rw [← ih, theta_shift hq0 hq h, mul_eq_zero, or_iff_right (neg_ne_zero.2 (mul_ne_zero hq0 h)), pow_succ]
    rw [show y * (q ^ i * q) = q * (y * q ^ i) by ring]

end QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection
