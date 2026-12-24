import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.KernelCoeffBound
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.NormZpowLe
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.PochInfGrowth

/-!
# `GaroufalidisWheelerConnection`, step 81 of 111: `laplaceNumTerm_bound`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 laplaceNumTerm_bound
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

/-- A Gaussian bound for the terms of `laplaceNum`, uniform on compact sets. -/
theorem laplaceNumTerm_bound (hr0 : r ≠ 0) (hr : ‖r‖ < 1) {R : ℝ} (hR : 1 ≤ R) :
    ∃ C D : ℝ, 0 ≤ C ∧ 0 < D ∧ ∀ x l : ℂ, x ≠ 0 → l ≠ 0 → ‖x‖ ≤ R → ‖x⁻¹‖ ≤ R → ‖l‖ ≤ R → ‖l⁻¹‖ ≤ R →
      ∀ n : ℤ, ‖laplaceNumTerm r x l n‖ ≤ C * (‖r‖ ^ (n.natAbs ^ 2) * D ^ n.natAbs) := by
  have hρ : 0 < ‖r‖ := norm_pos_iff.2 hr0
  have hR0 : 0 < R := by linarith
  obtain ⟨C1, hC1, hC⟩ := kernelCoeff_bound hr
  obtain ⟨D1, hD1, hN⟩ := gauss_growth (R := R) hρ hr hC1 one_le_two hR
  obtain ⟨D2, A, hD2, hA, hP⟩ := pochInf_growth hr0 hr (R := R ^ 2) (by nlinarith)
  have hN' := hN (kernelCoeff r) hC
  have hρi : 1 ≤ ‖r‖⁻¹ := (one_le_inv₀ hρ).2 hr.le
  refine ⟨D1 * D2, R ^ 3 * (2 * R) * A * ‖r‖⁻¹, by positivity, by positivity, ?_⟩
  intro x l hx hl x1 x2 l1 l2 n
  have a1 := norm_zpow_le l1 l2 n
  have a2 : ‖x ^ (2 * n)‖ ≤ (R ^ 2) ^ n.natAbs := by
    refine (norm_zpow_le x1 x2 (2 * n)).trans (le_of_eq ?_)
    rw [← pow_mul]; congr 1; omega
  have hxi : ‖(x ^ 2)⁻¹‖ ≤ R ^ 2 := by
    rw [← inv_pow, norm_pow]; exact pow_le_pow_left₀ (norm_nonneg _) x2 2
  have split : ‖laplaceNumTerm r x l n‖ = ‖r ^ (3 * n ^ 2 + n)‖ * ‖l ^ n‖ * ‖x ^ (2 * n)‖ *
      ‖kernelSeries r (r ^ (2 * n) * x)‖ * ‖pochInf (r ^ 4) (r ^ (2 - 4 * n) * (x ^ 2)⁻¹)‖ := by
    unfold laplaceNumTerm; simp only [norm_mul]
  rw [split]
  rcases Int.eq_nat_or_neg n with ⟨m, rfl | rfl⟩
  · simp only [Int.natAbs_natCast] at a1 a2 ⊢
    have b1 : ‖kernelSeries r (r ^ (2 * (m : ℤ)) * x)‖ ≤ D1 := by
      have := (hN' 0 (r ^ (2 * (m : ℤ)) * x) (by
        rw [mul_zero, pow_zero, mul_one, norm_mul, show 2 * (m : ℤ) = (2 * m : ℕ) by push_cast; rfl, zpow_natCast, norm_pow]
        exact (mul_le_of_le_one_left (norm_nonneg _) (pow_le_one₀ hρ.le hr.le)).trans x1)).2
      simpa [kernelSeries] using this
    have b2 := hP m (r ^ (2 - 4 * (m : ℤ)) * (x ^ 2)⁻¹) (by
      rw [norm_mul, mul_right_comm, norm_zpow, ← zpow_natCast, ← zpow_add₀ hρ.ne',
        show 2 - 4 * (m : ℤ) + (4 * m : ℕ) = (2 : ℕ) by push_cast; ring, zpow_natCast]
      exact (mul_le_of_le_one_left (norm_nonneg _) (pow_le_one₀ hρ.le hr.le)).trans hxi)
    have e : ‖r ^ (3 * (m : ℤ) ^ 2 + m)‖ = ‖r‖ ^ (m ^ 2) * ‖r‖ ^ m * ‖r‖ ^ (2 * m ^ 2) := by
      rw [norm_zpow, ← pow_add, ← pow_add, ← zpow_natCast]; congr 1; push_cast; ring
    have e1 : ‖r‖ ^ m ≤ 1 := pow_le_one₀ hρ.le hr.le
    rw [e]
    set Y := ‖pochInf (r ^ 4) (r ^ (2 - 4 * (m : ℤ)) * (x ^ 2)⁻¹)‖
    calc _ = ‖r‖ ^ (m ^ 2) * ‖r‖ ^ m * ‖l ^ (m : ℤ)‖ * ‖x ^ (2 * (m : ℤ))‖ *
          ‖kernelSeries r (r ^ (2 * (m : ℤ)) * x)‖ * (Y * ‖r‖ ^ (2 * m ^ 2)) := by ring
      _ ≤ ‖r‖ ^ (m ^ 2) * 1 * R ^ m * (R ^ 2) ^ m * D1 * (D2 * A ^ m) := by gcongr
      _ = D1 * D2 * (‖r‖ ^ (m ^ 2) * (R ^ 3 * A) ^ m) := by
          have : (R ^ 3 * A) ^ m = R ^ m * (R ^ 2) ^ m * A ^ m := by
            rw [← mul_pow, ← mul_pow]; congr 1; ring
          rw [this]; ring
      _ ≤ _ := by
        refine mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by positivity) ?_ _)
          (by positivity)) (by positivity)
        calc R ^ 3 * A = R ^ 3 * 1 * A * 1 := by ring
          _ ≤ R ^ 3 * (2 * R) * A * ‖r‖⁻¹ := by gcongr; linarith
  · simp only [Int.natAbs_neg, Int.natAbs_natCast] at a1 a2 ⊢
    have b1 := (hN' m (r ^ (2 * -(m : ℤ)) * x) (by
      rw [norm_mul, mul_right_comm, norm_zpow, ← zpow_natCast, ← zpow_add₀ hρ.ne',
        show 2 * -(m : ℤ) + (2 * m : ℕ) = 0 by push_cast; ring, zpow_zero, one_mul]
      exact x1)).2
    change ‖kernelSeries r _‖ * _ ≤ _ at b1
    have b2 : ‖pochInf (r ^ 4) (r ^ (2 - 4 * -(m : ℤ)) * (x ^ 2)⁻¹)‖ ≤ D2 := by
      have := hP 0 (r ^ (2 - 4 * -(m : ℤ)) * (x ^ 2)⁻¹) (by
        rw [mul_zero, pow_zero, mul_one, norm_mul,
          show 2 - 4 * -(m : ℤ) = (2 + 4 * m : ℕ) by push_cast; ring, zpow_natCast, norm_pow]
        exact (mul_le_of_le_one_left (norm_nonneg _) (pow_le_one₀ hρ.le hr.le)).trans hxi)
      simpa using this
    have e : ‖r ^ (3 * (-(m : ℤ)) ^ 2 + -m)‖ = ‖r‖ ^ (m ^ 2) * ‖r‖ ^ (m ^ 2) * ‖r‖⁻¹ ^ m * ‖r‖ ^ (m ^ 2) := by
      rw [norm_zpow, inv_pow, ← zpow_natCast, ← zpow_natCast, ← zpow_neg, ← zpow_add₀ hρ.ne',
        ← zpow_add₀ hρ.ne', ← zpow_add₀ hρ.ne']; congr 1; push_cast; ring
    have e1 : ‖r‖ ^ (m ^ 2) ≤ 1 := pow_le_one₀ hρ.le hr.le
    rw [e]
    set Y := ‖kernelSeries r (r ^ (2 * -(m : ℤ)) * x)‖
    calc _ = ‖r‖ ^ (m ^ 2) * ‖r‖ ^ (m ^ 2) * ‖r‖⁻¹ ^ m * ‖l ^ (-(m : ℤ))‖ * ‖x ^ (2 * -(m : ℤ))‖ *
          (Y * ‖r‖ ^ (m ^ 2)) * ‖pochInf (r ^ 4) (r ^ (2 - 4 * -(m : ℤ)) * (x ^ 2)⁻¹)‖ := by ring
      _ ≤ ‖r‖ ^ (m ^ 2) * 1 * ‖r‖⁻¹ ^ m * R ^ m * (R ^ 2) ^ m * (D1 * (2 * R) ^ m) * D2 := by gcongr
      _ = D1 * D2 * (‖r‖ ^ (m ^ 2) * (R ^ 3 * (2 * R) * ‖r‖⁻¹) ^ m) := by
          have : (R ^ 3 * (2 * R) * ‖r‖⁻¹) ^ m = ‖r‖⁻¹ ^ m * R ^ m * (R ^ 2) ^ m * (2 * R) ^ m := by
            rw [← mul_pow, ← mul_pow, ← mul_pow]; congr 1; ring
          rw [this]; ring
      _ ≤ _ := by
        refine mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by positivity) ?_ _)
          (by positivity)) (by positivity)
        calc R ^ 3 * (2 * R) * ‖r‖⁻¹ = R ^ 3 * (2 * R) * 1 * ‖r‖⁻¹ := by ring
          _ ≤ _ := by gcongr

end QOU.QCalculus.GaroufalidisWheelerConnection
