import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.KronSummable
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.KroneckerCoeffEq
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.TsumIntShear

/-!
# `GaroufalidisWheelerHypergeometricConnection`, step 21 of 61: `kron_theta`

One archimedean step per module; the overview is in
`GaroufalidisWheelerHypergeometricConnection.lean`.

Archimedean step: T2 kron_theta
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

/-- `θ(t) Σ_k t^k/(1 − A q^k) = e₀(A) θ(At)` -/
theorem kron_theta (hq0 : q ≠ 0) (hq : ‖q‖ < 1) {A : ℂ} (hA0 : A ≠ 0) (hA : ∀ s : ℤ, 1 - A * q ^ s ≠ 0)
    {t : ℂ} (h1 : ‖q‖ < ‖t‖) (h2 : ‖t‖ < 1) :
    jacobiTheta t q * ∑' s : ℤ, t ^ s * (1 - A * q ^ s)⁻¹ = kroneckerCoeff q A 0 * jacobiTheta (A * t) q := by
  have ht : t ≠ 0 := norm_pos_iff.1 ((norm_nonneg _).trans_lt h1)
  have s1 := thetaCoeff_summable hq0 hq ht
  have s2 := kron_summable hq0 hq hA0 hA h1 h2
  have s := summable_mul_of_summable_norm s1 s2
  have e1 := (tsum_mul_tsum_of_summable_norm s1 s2).trans (tsum_int_shear s)
  rw [theta_eq, e1, theta_eq, ← tsum_mul_left]
  clear e1 s s1 s2
  refine tsum_congr fun m => ?_
  rw [mul_zpow, show kroneckerCoeff q A 0 * (thetaCoeff q m * (A ^ m * t ^ m)) = t ^ m * (thetaCoeff q m * A ^ m * kroneckerCoeff q A 0) by ring,
    ← kroneckerCoeff_eq hq0 hq hA0 hA m, kroneckerCoeff, ← tsum_mul_left]
  refine tsum_congr fun i => ?_
  have : t ^ m = t ^ i * t ^ (m - i) := by rw [← zpow_add₀ ht]; congr 1; ring
  rw [this]; ring

end QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection
