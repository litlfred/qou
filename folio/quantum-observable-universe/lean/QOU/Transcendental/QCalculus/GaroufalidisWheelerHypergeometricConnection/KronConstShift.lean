import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.KroneckerCoeffEq

/-!
# `GaroufalidisWheelerHypergeometricConnection`, step 37 of 61: `kron_const_shift`

One archimedean step per module; the overview is in
`GaroufalidisWheelerHypergeometricConnection.lean`.

Archimedean step: T2 kron_const_shift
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

/-- `e₀(A) θ(A)` is invariant under `A ↦ qA`. -/
theorem kron_const_shift (hq0 : q ≠ 0) (hq : ‖q‖ < 1) {A : ℂ} (hA0 : A ≠ 0) (hA : ∀ s : ℤ, 1 - A * q ^ s ≠ 0) :
    kroneckerCoeff q (q * A) 0 * jacobiTheta (q * A) q = kroneckerCoeff q A 0 * jacobiTheta A q := by
  have h1 : kroneckerCoeff q (q * A) 0 = kroneckerCoeff q A 1 := by
    unfold kroneckerCoeff
    refine tsum_congr fun i => ?_
    rw [show (1 : ℤ) - i = (0 - i) + 1 by ring, zpow_add_one₀ hq0]; congr 3; ring
  rw [h1, kroneckerCoeff_eq hq0 hq hA0 hA 1, theta_shift hq0 hq hA0]
  simp [thetaCoeff, tri]; ring

end QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection
