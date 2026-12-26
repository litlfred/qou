import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.Defs

/-!
# `GaroufalidisWheelerHypergeometricConnection`, step 23 of 61: `annulus_den`

One archimedean step per module; the overview is in
`GaroufalidisWheelerHypergeometricConnection.lean`.

Archimedean step: T2 annulus_den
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

/-- The poles `A q^s = 1` are avoided when `|q| < |A| ≤ 1` and `A ≠ 1`. -/
theorem annulus_den {A : ℂ} (hq0 : q ≠ 0) (hq : ‖q‖ < 1) (h1 : ‖q‖ < ‖A‖) (h2 : ‖A‖ ≤ 1) (hA : A ≠ 1) (s : ℤ) :
    1 - A * q ^ s ≠ 0 := by
  intro h
  have h3 := congrArg norm (sub_eq_zero.1 h)
  rw [norm_one, norm_mul, norm_zpow] at h3
  have hq' : 0 < ‖q‖ := norm_pos_iff.2 hq0
  rcases lt_trichotomy s 0 with hs | rfl | hs
  · have : ‖q‖⁻¹ ≤ ‖q‖ ^ s := by
      rw [← zpow_neg_one]; exact zpow_le_zpow_right_of_le_one₀ hq' hq.le (by omega)
    have h4 : 1 < ‖A‖ * ‖q‖ ^ s := by
      calc 1 < ‖A‖ * ‖q‖⁻¹ := by rw [← div_eq_mul_inv, one_lt_div hq']; exact h1
        _ ≤ _ := mul_le_mul_of_nonneg_left this (norm_nonneg _)
    linarith
  · rw [zpow_zero, mul_one] at h; exact hA (sub_eq_zero.1 h).symm
  · have : ‖q‖ ^ s ≤ ‖q‖ := by
      simpa using zpow_le_zpow_right_of_le_one₀ hq' hq.le (show (1 : ℤ) ≤ s by omega)
    have : ‖A‖ * ‖q‖ ^ s ≤ 1 * ‖q‖ := mul_le_mul h2 this (by positivity) zero_le_one
    linarith

end QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection
