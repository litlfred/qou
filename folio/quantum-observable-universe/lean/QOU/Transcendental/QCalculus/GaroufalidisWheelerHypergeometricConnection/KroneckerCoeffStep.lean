import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.ThetaEq
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.KroneckerCoeffSummable

/-!
# `GaroufalidisWheelerHypergeometricConnection`, step 18 of 61: `kroneckerCoeff_step`

One archimedean step per module; the overview is in
`GaroufalidisWheelerHypergeometricConnection.lean`.

Archimedean step: T2 kroneckerCoeff_step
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

/-- The recursion `e_m = −A q^m e_{m−1}`. -/
theorem kroneckerCoeff_step (hq0 : q ≠ 0) (hq : ‖q‖ < 1) {A : ℂ} (hA0 : A ≠ 0) (hA : ∀ s : ℤ, 1 - A * q ^ s ≠ 0) (m : ℤ) :
    kroneckerCoeff q A m = -(A * q ^ m) * kroneckerCoeff q A (m - 1) := by
  have h1 : kroneckerCoeff q A (m - 1) = ∑' i : ℤ, thetaCoeff q (i - 1) * (1 - A * q ^ (m - i))⁻¹ := by
    unfold kroneckerCoeff
    rw [← (Equiv.subRight (1 : ℤ)).tsum_eq (fun i => thetaCoeff q i * (1 - A * q ^ (m - 1 - i))⁻¹)]
    refine tsum_congr fun i => ?_
    simp only [Equiv.subRight_apply]
    rw [show m - 1 - (i - 1) = m - i by ring]
  have s2 : Summable fun i : ℤ => thetaCoeff q (i - 1) * (1 - A * q ^ (m - i))⁻¹ := by
    refine ((Equiv.subRight (1 : ℤ)).summable_iff.2 (kroneckerCoeff_summable hq0 hq hA0 hA (m - 1))).congr fun i => ?_
    simp only [Function.comp, Equiv.subRight_apply]
    rw [show m - 1 - (i - 1) = m - i by ring]
  have h0 : ∑' i, thetaCoeff q i = 0 := by
    have := jacobiTheta_one (q := q)
    rw [theta_eq] at this; simpa using this
  rw [← sub_eq_zero, neg_mul, sub_neg_eq_add, h1, kroneckerCoeff, ← tsum_mul_left,
    ← (kroneckerCoeff_summable hq0 hq hA0 hA m).tsum_add (s2.mul_left _), ← h0]
  refine tsum_congr fun i => ?_
  rw [thetaCoeff_sub_one hq0, zpow_sub₀ hq0, zpow_neg]
  have := mul_inv_cancel₀ (hA (m - i))
  rw [zpow_sub₀ hq0, div_eq_mul_inv] at this
  rw [div_eq_mul_inv]
  linear_combination thetaCoeff q i * this

end QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection
