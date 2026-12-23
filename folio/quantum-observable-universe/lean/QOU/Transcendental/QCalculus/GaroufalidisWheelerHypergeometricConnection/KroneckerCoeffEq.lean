import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.KroneckerCoeffStep

/-!
# `GaroufalidisWheelerHypergeometricConnection`, step 19 of 61: `kroneckerCoeff_eq`

One archimedean step per module; the overview is in
`GaroufalidisWheelerHypergeometricConnection.lean`.

Archimedean step: T2 kroneckerCoeff_eq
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

/-- `e_m = θ_m A^m e₀`, from the recursion. -/
theorem kroneckerCoeff_eq (hq0 : q ≠ 0) (hq : ‖q‖ < 1) {A : ℂ} (hA0 : A ≠ 0) (hA : ∀ s : ℤ, 1 - A * q ^ s ≠ 0) (m : ℤ) :
    kroneckerCoeff q A m = thetaCoeff q m * A ^ m * kroneckerCoeff q A 0 := by
  have key : ∀ m : ℤ, kroneckerCoeff q A m = thetaCoeff q m * A ^ m * kroneckerCoeff q A 0 ↔ kroneckerCoeff q A (m - 1) = thetaCoeff q (m - 1) * A ^ (m - 1) * kroneckerCoeff q A 0 := by
    intro m
    have hc : -(A * q ^ m) ≠ 0 := neg_ne_zero.2 (mul_ne_zero hA0 (zpow_ne_zero _ hq0))
    have e : thetaCoeff q m * A ^ m = -(A * q ^ m) * (thetaCoeff q (m - 1) * A ^ (m - 1)) := by
      rw [thetaCoeff_sub_one hq0, zpow_sub_one₀ hA0, zpow_neg]
      have k1 := mul_inv_cancel₀ hA0; have k2 := mul_inv_cancel₀ (zpow_ne_zero m hq0)
      linear_combination -(thetaCoeff q m * A ^ m * (q ^ m * (q ^ m)⁻¹)) * k1 - (thetaCoeff q m * A ^ m) * k2
    rw [kroneckerCoeff_step hq0 hq hA0 hA m, e, mul_assoc, mul_right_inj' hc]
  induction m using Int.induction_on with
  | zero => simp [thetaCoeff, tri]
  | succ n ih => exact (key _).2 (by rwa [add_sub_cancel_right])
  | pred n ih => exact (key _).1 ih

end QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection
