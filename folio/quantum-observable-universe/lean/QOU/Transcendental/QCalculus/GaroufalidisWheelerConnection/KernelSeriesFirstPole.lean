import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.NormPowFourLt
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.Theta2Eq
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.Durfee
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.TsumAntidiag
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.TsumDiag

/-!
# `GaroufalidisWheelerConnection`, step 43 of 111: `kernelSeries_first_pole`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 kernelSeries_first_pole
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

/-- The value of `kernelSeries` at the first pole is a theta value over `(q;q)_∞`. -/
theorem kernelSeries_first_pole (hr0 : r ≠ 0) (hr : ‖r‖ < 1) {ε : ℂ} (hε : ε ^ 2 = 1) :
    kernelSeries r (ε * r⁻¹) * pochInf (r ^ 4) (r ^ 4) = jacobiTheta (ε * r⁻¹) (r ^ 2) := by
  have cCoef_eq : ∀ (q : ℂ) (k : ℕ), cCoef q k =
      ∑ x ∈ antidiagonal k, (qPoch q x.1)⁻¹ * (qPoch q x.2)⁻¹ := by
    intro q k
    rw [Finset.Nat.sum_antidiagonal_eq_sum_range_succ (fun a b => (qPoch q a)⁻¹ * (qPoch q b)⁻¹)]
    refine sum_congr rfl fun i _ => ?_
    rw [← prod_one_sub_mul_pow, ← prod_one_sub_mul_pow, one_div, mul_inv]; rfl
  have hq := norm_pow_four_lt hr
  obtain ⟨K, h1, hK⟩ := exists_inv_bound hq
  have hK0 : 0 ≤ K := by linarith
  have hε0 : ε ≠ 0 := fun h => by simp [h] at hε
  have hεn : ‖ε‖ = 1 := by
    have : ‖ε‖ ^ 2 = 1 := by rw [← norm_pow, hε, norm_one]
    exact (pow_eq_one_iff_of_nonneg (norm_nonneg _) two_ne_zero).1 this
  set P : ℕ → ℂ := fun k => (qPoch (r ^ 4) k)⁻¹ with hP
  let f : ℕ × ℕ → ℂ := fun x => (-ε) ^ (x.1 + x.2) * r ^ ((x.1 + x.2) ^ 2) * (P x.1 * P x.2)
  have hf : Summable f := by
    have hg := summable_geometric_of_lt_one (norm_nonneg r) hr
    refine Summable.of_norm_bounded ((hg.mul_of_nonneg hg (fun _ => by positivity)
      (fun _ => by positivity)).mul_right (K * K)) fun x => ?_
    simp only [f]
    rw [norm_mul, norm_mul, norm_mul, norm_pow, norm_neg, hεn, one_pow, one_mul, norm_pow, ← pow_add]
    refine mul_le_mul (pow_le_pow_of_le_one (norm_nonneg _) hr.le (Nat.le_self_pow two_ne_zero _))
      (mul_le_mul (hK _) (hK _) (norm_nonneg _) hK0) (by positivity) (by positivity)
  have e1 : kernelSeries r (ε * r⁻¹) = ∑' x, f x := by
    rw [tsum_antidiag hf]
    unfold kernelSeries
    refine tsum_congr fun k => ?_
    have : ∀ x ∈ antidiagonal k, f x = (-ε) ^ k * r ^ (k ^ 2) * (P x.1 * P x.2) := fun x hx => by
      simp only [f, mem_antidiagonal.1 hx]
    rw [sum_congr rfl this, ← mul_sum, ← cCoef_eq]
    unfold kernelCoeff
    have hk : r ^ k ≠ 0 := pow_ne_zero _ hr0
    rw [mul_pow, inv_pow, neg_pow ε, pow_add]
    calc _ = (-1) ^ k * r ^ k ^ 2 * (r ^ k * (r ^ k)⁻¹) * ε ^ k * cCoef (r ^ 4) k := by ring
      _ = _ := by rw [mul_inv_cancel₀ hk]; ring
  have hE2 : (-ε) ^ 2 = 1 := by rw [neg_sq, hε]
  have e2 : ∑' x, f x = ∑' j : ℤ, ((-ε) ^ j * r ^ (j ^ 2)) * (pochInf (r ^ 4) (r ^ 4))⁻¹ := by
    rw [tsum_diag hf]
    refine tsum_congr fun j => ?_
    have hn : ∀ b : ℕ, f (b + j.toNat, b + (-j).toNat) =
        ((-ε) ^ j * r ^ (j ^ 2)) * ((r ^ 4) ^ (b * (b + j.natAbs)) * (P b * P (b + j.natAbs))) := by
      intro b
      simp only [f]
      have h4 : (r ^ 4) ^ (b * (b + j.natAbs)) = r ^ ((4 * (b * (b + j.natAbs)) : ℕ) : ℤ) := by
        rw [zpow_natCast, ← pow_mul]
      have hE : ∀ c : ℕ, (-ε) ^ (2 * c) = 1 := fun c => by rw [pow_mul, hE2, one_pow]
      rw [h4]
      rcases Int.eq_nat_or_neg j with ⟨m, rfl | rfl⟩
      · have : r ^ ((b + m + b) ^ 2) = r ^ ((m : ℤ) ^ 2) * r ^ ((4 * (b * (b + m)) : ℕ) : ℤ) := by
          rw [← zpow_add₀ hr0, ← zpow_natCast]; congr 1; push_cast; ring
        have h5 : (-ε) ^ (b + m + b) = (-ε) ^ m := by
          rw [show b + m + b = 2 * b + m by ring, pow_add, hE, one_mul]
        simp only [Int.toNat_natCast, Int.toNat_neg_natCast, add_zero, Int.natAbs_natCast, zpow_natCast (-ε)]
        rw [this, h5]; ring
      · have : r ^ ((b + (b + m)) ^ 2) = r ^ ((-(m : ℤ)) ^ 2) * r ^ ((4 * (b * (b + m)) : ℕ) : ℤ) := by
          rw [← zpow_add₀ hr0, ← zpow_natCast]; congr 1; push_cast; ring
        have h5 : (-ε) ^ (b + (b + m)) = ((-ε) ^ m)⁻¹ := by
          have h6 : (-ε) ^ m * (-ε) ^ m = 1 := by rw [← pow_add, ← two_mul, hE]
          rw [show b + (b + m) = 2 * b + m by ring, pow_add, hE, one_mul]
          exact eq_inv_of_mul_eq_one_left h6
        simp only [neg_neg, Int.toNat_natCast, Int.toNat_neg_natCast, add_zero, Int.natAbs_neg,
          Int.natAbs_natCast, zpow_neg (-ε), zpow_natCast (-ε)]
        rw [this, h5]; ring
    simp only [hn]
    rw [tsum_mul_left, (durfee hq _).2]
  rw [e1, e2, tsum_mul_right, mul_assoc, inv_mul_cancel₀ (pochInf_ne_zero hq hq), mul_one, theta2_eq]
  refine tsum_congr fun j => ?_
  have hj : r ^ j ≠ 0 := zpow_ne_zero _ hr0
  rw [neg_eq_neg_one_mul ε, mul_zpow, mul_zpow, inv_zpow, zpow_add₀ hr0]
  calc _ = (-1) ^ j * ε ^ j * r ^ j ^ 2 * (r ^ j * (r ^ j)⁻¹) := by rw [mul_inv_cancel₀ hj]; ring
    _ = _ := by ring

end QOU.QCalculus.GaroufalidisWheelerConnection
