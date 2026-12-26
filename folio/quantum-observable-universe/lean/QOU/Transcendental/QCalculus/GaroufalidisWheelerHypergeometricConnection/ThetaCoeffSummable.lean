import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.Defs

/-!
# `GaroufalidisWheelerHypergeometricConnection`, step 11 of 61: `thetaCoeff_summable`

One archimedean step per module; the overview is in
`GaroufalidisWheelerHypergeometricConnection.lean`.

Archimedean step: T2 thetaCoeff_summable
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

/-- The theta series converges absolutely. -/
theorem thetaCoeff_summable (hq0 : q ≠ 0) (hq : ‖q‖ < 1) {t : ℂ} (ht : t ≠ 0) : Summable fun i => ‖thetaCoeff q i * t ^ i‖ := by
  have := (MathlibExt.QPochhammerTheta.jacobiThetaTerm_summable (t := t) (q := q) ht hq0 hq).norm
  exact this

end QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection
