import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.KronTheta
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.KronSymm
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.ThetaZero

/-!
# `GaroufalidisWheelerHypergeometricConnection`, step 31 of 61: `kron_const_eq`

One archimedean step per module; the overview is in
`GaroufalidisWheelerHypergeometricConnection.lean`.

Archimedean step: T2 kron_const_eq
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

/-- `e₀(A) θ(A)` is the same at `A` and `t` -/
theorem kron_const_eq (hq0 : q ≠ 0) (hq : ‖q‖ < 1) {A t : ℂ} (hA1 : ‖q‖ < ‖A‖) (hA2 : ‖A‖ < 1) (h1 : ‖q‖ < ‖t‖)
    (h2 : ‖t‖ < 1) (hne : A * t ≠ q) : kroneckerCoeff q A 0 * jacobiTheta A q = kroneckerCoeff q t 0 * jacobiTheta t q := by
  have hA0 : A ≠ 0 := norm_pos_iff.1 ((norm_nonneg _).trans_lt hA1)
  have ht0 : t ≠ 0 := norm_pos_iff.1 ((norm_nonneg _).trans_lt h1)
  have ne : ∀ {z : ℂ}, ‖z‖ < 1 → z ≠ 1 := fun h e => by rw [e, norm_one] at h; exact lt_irrefl _ h
  have k1 := kron_theta hq0 hq hA0 (annulus_den hq0 hq hA1 hA2.le (ne hA2)) h1 h2
  have k2 := kron_theta hq0 hq ht0 (annulus_den hq0 hq h1 h2.le (ne h2)) hA1 hA2
  rw [← kron_symm hq0 hq hA1 hA2 h1 h2, mul_comm t A] at k2
  have hq' : 0 < ‖q‖ := norm_pos_iff.2 hq0
  have h0 : jacobiTheta (A * t) q ≠ 0 := by
    intro h
    obtain ⟨n, hn⟩ := theta_zero hq0 hq (mul_ne_zero hA0 ht0) h
    have hN := congrArg norm hn
    rw [norm_mul, norm_zpow] at hN
    have b1 : ‖q‖ ^ (2 : ℤ) < ‖q‖ ^ n := by
      rw [← hN, zpow_ofNat, pow_two]; exact mul_lt_mul'' hA1 h1 (norm_nonneg _) (norm_nonneg _)
    have b2 : ‖q‖ ^ n < ‖q‖ ^ (0 : ℤ) := by
      rw [← hN, zpow_zero]; exact mul_lt_one_of_nonneg_of_lt_one_left (norm_nonneg _) hA2 h2.le
    have c1 := (zpow_lt_zpow_iff_right_of_lt_one₀ hq' hq).1 b1
    have c2 := (zpow_lt_zpow_iff_right_of_lt_one₀ hq' hq).1 b2
    have : n = 1 := by omega
    rw [this, zpow_one] at hn; exact hne hn
  refine mul_right_cancel₀ h0 ?_
  linear_combination jacobiTheta t q * k2 - jacobiTheta A q * k1

end QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection
