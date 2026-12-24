import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.Defs

/-!
# `GaroufalidisWheelerHypergeometricConnection`, step 33 of 61: `theta_near_one`

One archimedean step per module; the overview is in
`GaroufalidisWheelerHypergeometricConnection.lean`.

Archimedean step: T2 theta_near_one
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

/-- The theta function has the factor `1 − A`. -/
theorem theta_near_one (hq0 : q ≠ 0) (hq : ‖q‖ < 1) {A : ℂ} (hA : A ≠ 0) :
    jacobiTheta A q = (1 - A) * (-A⁻¹ * (pochInf q (q * A) * pochInf q (A⁻¹ * q) * pochInf q q)) := by
  rw [theta_product hq0 hq hA, pochInf_shift hq A⁻¹]
  have := mul_inv_cancel₀ hA
  linear_combination (pochInf q (q * A) * pochInf q (A⁻¹ * q) * pochInf q q) * (-this)

end QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection
