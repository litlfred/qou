import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.InvQPochStep
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.NormPowFourLt

/-!
# `GaroufalidisWheelerConnection`, step 25 of 109: `convCoeff_rec`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 convCoeff_rec
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerConnection

open Filter Topology Finset
open QOU.QCalculus.GaroufalidisWheelerFigureEight MathlibExt.QEulerSeries
open QOU.QCalculus.GaroufalidisWheelerSlash (e e_add e_half e_int e_ne_zero e_one)
open MathlibExt.QPochhammerTheta (jacobiTheta jacobiThetaTerm jacobiTheta_div_q jacobiTheta_mul_q
  jacobiTheta_one)
open QOU.Core.QGammaTower (qPoch)
open QOU.Core.QPochhammerConvolution

variable {r : ℂ}

/-- The recursion of `convCoeff`. -/
theorem convCoeff_rec (hr0 : r ≠ 0) (hr : ‖r‖ < 1) (k : ℕ) :
    (1 - r ^ (4 * (k + 2))) * convCoeff r (k + 2) =
      2 * convCoeff r (k + 1) + (r ^ (4 * (k + 1)))⁻¹ * convCoeff r k := by
  set P : ℕ → ℂ := fun k => (qPoch (r ^ 4) k)⁻¹ with hP
  have hs : ∀ j, (1 - r ^ (4 * (j + 1))) * P (j + 1) = P j := fun j => by
    rw [pow_mul]; exact inv_qPoch_step (norm_pow_four_lt hr) j
  have a1 : (1 - r ^ (4 * (k + 2))) * convCoeff r (k + 2) =
      (∑ x ∈ antidiagonal (k + 2), (r ^ (4 * x.1 * x.2))⁻¹ * (P x.1 * ((1 - r ^ (4 * x.2)) * P x.2))) +
      ∑ x ∈ antidiagonal (k + 2), (r ^ (4 * x.1 * x.2))⁻¹ * (r ^ (4 * x.2) * ((1 - r ^ (4 * x.1)) * P x.1) * P x.2) := by
    rw [convCoeff, mul_sum, ← sum_add_distrib]
    refine sum_congr rfl fun x hx => ?_
    rw [← mem_antidiagonal.1 hx, mul_add, pow_add]; ring
  have a2 : ∑ x ∈ antidiagonal (k + 2), (r ^ (4 * x.1 * x.2))⁻¹ * (r ^ (4 * x.2) * ((1 - r ^ (4 * x.1)) * P x.1) * P x.2) = convCoeff r (k + 1) := by
    rw [Finset.Nat.sum_antidiagonal_succ]
    simp only [hs, mul_zero, pow_zero, sub_self, zero_mul, zero_add, convCoeff]
    refine sum_congr rfl fun x _ => ?_
    have h4 : r ^ (4 * x.2) ≠ 0 := pow_ne_zero _ hr0
    rw [show 4 * (x.1 + 1) * x.2 = 4 * x.1 * x.2 + 4 * x.2 by ring, pow_add, mul_inv]
    calc _ = (r ^ (4 * x.1 * x.2))⁻¹ * ((r ^ (4 * x.2))⁻¹ * r ^ (4 * x.2)) * (P x.1 * P x.2) := by ring
      _ = _ := by rw [inv_mul_cancel₀ h4, mul_one]
  have a3 : ∑ x ∈ antidiagonal (k + 2), (r ^ (4 * x.1 * x.2))⁻¹ * (P x.1 * ((1 - r ^ (4 * x.2)) * P x.2)) =
      ∑ x ∈ antidiagonal (k + 1), (r ^ (4 * x.1 * (x.2 + 1)))⁻¹ * (P x.1 * P x.2) := by
    rw [Finset.Nat.sum_antidiagonal_succ']
    simp only [hs, mul_zero, pow_zero, sub_self, zero_mul, zero_add]
  have a4 : ∑ x ∈ antidiagonal (k + 1), (r ^ (4 * x.1 * (x.2 + 1)))⁻¹ * (P x.1 * P x.2) =
      convCoeff r (k + 1) + ∑ x ∈ antidiagonal (k + 1), (r ^ (4 * x.1 * (x.2 + 1)))⁻¹ * ((1 - r ^ (4 * x.1)) * P x.1 * P x.2) := by
    rw [convCoeff, ← sum_add_distrib]
    refine sum_congr rfl fun x _ => ?_
    have h4 : r ^ (4 * x.1) ≠ 0 := pow_ne_zero _ hr0
    rw [show 4 * x.1 * (x.2 + 1) = 4 * x.1 * x.2 + 4 * x.1 by ring, pow_add, mul_inv]
    calc _ = (r ^ (4 * x.1 * x.2))⁻¹ * (P x.1 * P x.2) * (r ^ (4 * x.1))⁻¹ := by ring
      _ = (r ^ (4 * x.1 * x.2))⁻¹ * (P x.1 * P x.2) * ((r ^ (4 * x.1))⁻¹ * r ^ (4 * x.1) + (r ^ (4 * x.1))⁻¹ * (1 - r ^ (4 * x.1))) := by ring
      _ = _ := by rw [inv_mul_cancel₀ h4]; ring
  have a5 : ∑ x ∈ antidiagonal (k + 1), (r ^ (4 * x.1 * (x.2 + 1)))⁻¹ * ((1 - r ^ (4 * x.1)) * P x.1 * P x.2) =
      (r ^ (4 * (k + 1)))⁻¹ * convCoeff r k := by
    rw [Finset.Nat.sum_antidiagonal_succ]
    simp only [hs, mul_zero, pow_zero, sub_self, zero_mul, zero_add, convCoeff, mul_sum]
    refine sum_congr rfl fun x hx => ?_
    rw [← mem_antidiagonal.1 hx, show 4 * (x.1 + 1) * (x.2 + 1) =
      4 * (x.1 + x.2 + 1) + 4 * x.1 * x.2 by ring, pow_add r (4 * (x.1 + x.2 + 1)), mul_inv]
    ring
  rw [a1, a2, a3, a4, a5]; ring

end QOU.QCalculus.GaroufalidisWheelerConnection
