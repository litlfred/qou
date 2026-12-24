import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.Defs

/-!
# `GaroufalidisWheelerHypergeometricConnection`, step 10 of 61: `theta_eq`

One archimedean step per module; the overview is in
`GaroufalidisWheelerHypergeometricConnection.lean`.

Archimedean step: T2 theta_eq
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

/-- The theta function as the sum of its coefficients times powers. -/
theorem theta_eq (t : ℂ) : jacobiTheta t q = ∑' i, thetaCoeff q i * t ^ i := rfl

end QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection
