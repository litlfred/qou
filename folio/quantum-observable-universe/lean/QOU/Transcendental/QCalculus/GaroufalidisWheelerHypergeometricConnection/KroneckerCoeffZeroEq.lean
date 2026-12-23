import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.KroneckerCoeffSummable

/-!
# `GaroufalidisWheelerHypergeometricConnection`, step 27 of 61: `kroneckerCoeff_zero_eq`

One archimedean step per module; the overview is in
`GaroufalidisWheelerHypergeometricConnection.lean`.

Archimedean step: T2 kroneckerCoeff_zero_eq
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

/-- `e₀(A)` is its polar part `1/(1 − A)` plus the tail. -/
theorem kroneckerCoeff_zero_eq (hq0 : q ≠ 0) (hq : ‖q‖ < 1) {A : ℂ} (hA0 : A ≠ 0) (hA : ∀ s : ℤ, 1 - A * q ^ s ≠ 0) :
    kroneckerCoeff q A 0 = (1 - A)⁻¹ + kroneckerTail q A := by
  unfold kroneckerCoeff kroneckerTail
  rw [(kroneckerCoeff_summable hq0 hq hA0 hA 0).tsum_eq_add_tsum_ite 0]
  congr 1
  simp [thetaCoeff, tri]

end QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection
