import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.KernelSeriesPoles
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.KernelSeriesFirstPole

/-!
# `GaroufalidisWheelerConnection`, step 86 of 111: `laplaceNum_pole`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 laplaceNum_pole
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

/-- value of `Φ` at a pole of the Borel transform -/
theorem laplaceNum_pole (hr0 : r ≠ 0) (hr : ‖r‖ < 1) {ε t : ℂ} (hε : ε ^ 2 = 1) (_ht : t ≠ 0) :
    laplaceNum r (ε * r⁻¹) (ε * r⁻¹ * t⁻¹) = jacobiTheta (ε * r⁻¹) (r ^ 2) * logSeries r t := by
  have hq := norm_pow_four_lt hr
  have hε0 : ε ≠ 0 := fun h => by simp [h] at hε
  have hQ := pochInf_ne_zero hq hq
  have hx2 : ((ε * r⁻¹) ^ 2)⁻¹ = r ^ 2 := by rw [mul_pow, hε, one_mul, inv_pow, inv_inv]
  have hinj : Function.Injective fun m : ℕ => -(m : ℤ) := fun a b h => by simpa using h
  unfold laplaceNum logSeries
  rw [← hinj.tsum_eq, ← tsum_mul_left]
  · refine tsum_congr fun m => ?_
    unfold laplaceNumTerm
    rw [hx2]
    have b1 : r ^ (2 * -(m : ℤ)) * (ε * r⁻¹) = ε * (r ^ (2 * m + 1))⁻¹ := by
      rw [show 2 * -(m : ℤ) = -((2 * m : ℕ) : ℤ) by push_cast; ring, zpow_neg, zpow_natCast, pow_succ, mul_inv]; ring
    have b2 : r ^ (2 - 4 * -(m : ℤ)) * r ^ 2 = r ^ 4 * (r ^ 4) ^ m := by
      rw [← pow_mul, ← pow_add, ← zpow_natCast r 2, ← zpow_add₀ hr0, ← zpow_natCast]; congr 1; push_cast; ring
    have b3 : qPoch (r ^ 4) m * pochInf (r ^ 4) (r ^ 4 * (r ^ 4) ^ m) = pochInf (r ^ 4) (r ^ 4) := by
      rw [← pow_succ']; exact (pochInf_self_split hq m).symm
    have b4 : (ε * r⁻¹ * t⁻¹) ^ (-(m : ℤ)) = ε ^ m * r ^ m * t ^ m := by
      have he : ε⁻¹ = ε := inv_eq_of_mul_eq_one_right (by rw [← pow_two, hε])
      rw [← inv_zpow', zpow_natCast, mul_inv, mul_inv, inv_inv, inv_inv, he, mul_pow, mul_pow]
    have b5 : (ε * r⁻¹) ^ (2 * -(m : ℤ)) = r ^ (2 * m) := by
      rw [zpow_mul, zpow_ofNat, mul_pow, hε, one_mul, inv_pow, ← inv_zpow', zpow_natCast, inv_inv, ← pow_mul]
    have b6 : r ^ (3 * (-(m : ℤ)) ^ 2 + -(m : ℤ)) * r ^ m * r ^ (2 * m) * (r ^ (m ^ 2))⁻¹ =
        r ^ (2 * (m : ℤ) ^ 2 + 2 * m) := by
      rw [← zpow_natCast r (m ^ 2), ← zpow_neg, ← zpow_natCast r m, ← zpow_natCast r (2 * m),
        ← zpow_add₀ hr0, ← zpow_add₀ hr0, ← zpow_add₀ hr0]; congr 1; push_cast; ring
    have b7 : ε ^ m * (-ε) ^ m = (-1) ^ m := by
      rw [← mul_pow, mul_neg, ← pow_two, hε]
    rw [b1, b2, b4, b5, kernelSeries_poles hr0 hr hε, ← kernelSeries_first_pole hr0 hr hε, ← b6, ← b7, ← b3]; ring
  · intro n hn
    by_contra hc
    have hn1 : 0 < n := by
      by_contra h; exact hc ⟨(-n).toNat, by simp only; omega⟩
    refine hn ?_
    obtain ⟨k, rfl⟩ : ∃ k : ℕ, n = k + 1 := ⟨(n - 1).toNat, by omega⟩
    unfold laplaceNumTerm
    have : pochInf (r ^ 4) (r ^ (2 - 4 * ((k : ℤ) + 1)) * ((ε * r⁻¹) ^ 2)⁻¹) = 0 := by
      rw [hx2]
      unfold pochInf
      refine tprod_of_exists_eq_zero ⟨k, ?_⟩
      rw [← pow_mul, ← zpow_natCast r 2, ← zpow_natCast r (4 * k), ← zpow_add₀ hr0, ← zpow_add₀ hr0]
      rw [show 2 - 4 * ((k : ℤ) + 1) + (2 : ℕ) + (4 * k : ℕ) = 0 by push_cast; ring, zpow_zero, sub_self]
    rw [this, mul_zero]

end QOU.QCalculus.GaroufalidisWheelerConnection
