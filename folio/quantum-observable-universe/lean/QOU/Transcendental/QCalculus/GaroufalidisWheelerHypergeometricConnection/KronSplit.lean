import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.KronSummable
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.AnnulusDen

/-!
# `GaroufalidisWheelerHypergeometricConnection`, step 24 of 61: `kron_split`

One archimedean step per module; the overview is in
`GaroufalidisWheelerHypergeometricConnection.lean`.

Archimedean step: T2 kron_split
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

/-- symmetry of the Kronecker series -/
theorem kron_split (hq0 : q ≠ 0) (hq : ‖q‖ < 1) {A t : ℂ} (hA1 : ‖q‖ < ‖A‖) (hA2 : ‖A‖ < 1) (h1 : ‖q‖ < ‖t‖)
    (h2 : ‖t‖ < 1) : ∑' s : ℤ, t ^ s * (1 - A * q ^ s)⁻¹ =
      ∑' k : ℕ, t ^ k * (1 - A * q ^ k)⁻¹ - q / (t * A) * ∑' k : ℕ, (q / t) ^ k * (1 - q / A * q ^ k)⁻¹ := by
  have hA0 : A ≠ 0 := norm_pos_iff.1 ((norm_nonneg _).trans_lt hA1)
  have ht0 : t ≠ 0 := norm_pos_iff.1 ((norm_nonneg _).trans_lt h1)
  have hA : A ≠ 1 := fun h => by rw [h, norm_one] at hA2; exact lt_irrefl _ hA2
  have hd := annulus_den hq0 hq hA1 hA2.le hA
  have s := (kron_summable hq0 hq hA0 hd h1 h2).of_norm
  have s1 : Summable fun n : ℕ => t ^ (n : ℤ) * (1 - A * q ^ (n : ℤ))⁻¹ := s.comp_injective Nat.cast_injective
  have s2 : Summable fun n : ℕ => t ^ (-((n : ℤ) + 1)) * (1 - A * q ^ (-((n : ℤ) + 1)))⁻¹ :=
    s.comp_injective (i := fun n : ℕ => -((n : ℤ) + 1)) fun a b h => by simpa using h
  have e0 := tsum_of_nat_of_neg_add_one (f := fun s : ℤ => t ^ s * (1 - A * q ^ s)⁻¹) s1 s2
  rw [e0, sub_eq_add_neg, ← neg_mul, ← tsum_mul_left]
  clear e0 s s1 s2 hd
  congr 1
  refine tsum_congr fun n => ?_
  have hn : q ^ (n + 1) ≠ 0 := pow_ne_zero _ hq0
  have e1 : ∀ z : ℂ, z ^ (-((n : ℤ) + 1)) = (z ^ (n + 1))⁻¹ := by
    intro z; rw [zpow_neg]; congr 1
  have e2 : 1 - A * (q ^ (n + 1))⁻¹ = -(A * (q ^ (n + 1))⁻¹) * (1 - q / A * q ^ n) := by
    rw [pow_succ] at hn ⊢
    have k1 := mul_inv_cancel₀ hn; have k2 := mul_inv_cancel₀ hA0
    rw [div_eq_mul_inv]
    linear_combination -(A * A⁻¹) * k1 - k2
  beta_reduce
  rw [e1, e1, e2, mul_inv, inv_neg, mul_inv, inv_inv, div_pow, pow_succ, pow_succ, div_eq_mul_inv, div_eq_mul_inv, mul_inv, mul_inv]
  ring

end QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection
