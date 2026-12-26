import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.DenBound

/-!
# `GaroufalidisWheelerHypergeometricConnection`, step 14 of 61: `kron_bound`

One archimedean step per module; the overview is in
`GaroufalidisWheelerHypergeometricConnection.lean`.

Archimedean step: T2 kron_bound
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

/-- the terms of the Kronecker series -/
theorem kron_bound (hq0 : q ≠ 0) (hq : ‖q‖ < 1) {A : ℂ} (hA0 : A ≠ 0) (hA : ∀ s : ℤ, 1 - A * q ^ s ≠ 0)
    {t : ℂ} (h1 : ‖q‖ < ‖t‖) (h2 : ‖t‖ < 1) :
    ∃ C r : ℝ, 0 ≤ C ∧ 0 ≤ r ∧ r < 1 ∧ ∀ s : ℤ, ‖t ^ s * (1 - A * q ^ s)⁻¹‖ ≤ C * r ^ s.natAbs := by
  obtain ⟨C, h0, hp, hn⟩ := den_bound hq0 hq hA0 hA
  have ht : 0 < ‖t‖ := (norm_nonneg _).trans_lt h1
  refine ⟨C, max ‖t‖ (‖q‖ / ‖t‖), h0, le_max_of_le_left ht.le, max_lt h2 ((div_lt_one ht).2 h1), fun s => ?_⟩
  rcases Int.eq_nat_or_neg s with ⟨n, rfl | rfl⟩
  · rw [Int.natAbs_natCast, norm_mul, norm_zpow, zpow_natCast, mul_comm]
    exact mul_le_mul (hp n) (pow_le_pow_left₀ ht.le (le_max_left _ _) n) (by positivity) h0
  · rw [Int.natAbs_neg, Int.natAbs_natCast, norm_mul, norm_zpow, zpow_neg, zpow_natCast]
    calc (‖t‖ ^ n)⁻¹ * ‖(1 - A * q ^ (-(n : ℤ)))⁻¹‖ ≤ (‖t‖ ^ n)⁻¹ * (C * ‖q‖ ^ n) :=
          mul_le_mul_of_nonneg_left (hn n) (by positivity)
      _ = C * (‖q‖ / ‖t‖) ^ n := by rw [div_pow]; ring
      _ ≤ _ := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by positivity) (le_max_right _ _) n) h0

end QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection
