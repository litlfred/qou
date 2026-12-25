import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.NormE

/-!
# `GaroufalidisWheelerHypergeometricConnection`, step 56 of 61: `norm_e_lt_one`

One archimedean step per module; the overview is in
`GaroufalidisWheelerHypergeometricConnection.lean`.

Archimedean step: T2 norm_e_lt_one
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

variable {τ : ℂ}

/-- `|e(τ)| < 1` for `Im τ > 0`. -/
theorem norm_e_lt_one (h : 0 < τ.im) : ‖e τ‖ < 1 := by
  rw [norm_e, Real.exp_lt_one_iff]
  have := mul_pos Real.two_pi_pos h
  linarith

end QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection
