import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.BilateralSumEq
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.TsumMulTsumShift
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.SummableTheta

/-!
# `GaroufalidisWheelerConnection`, step 77 of 111: `fMinus1_series_eq`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 fMinus1_series_eq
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

/-- The logarithmic series at `t = ∞` is summable, and its two parts combine to the coefficients of `bilateralSum`. -/
theorem fMinus1_series_eq (hr0 : r ≠ 0) (hr : ‖r‖ < 1) {t : ℂ} (ht : t ≠ 0) :
    (Summable fun k : ℕ => (harm (r ^ 4) k - 2 * lambertSum (r ^ 4)) *
        ((-1) ^ k * (r ^ 4) ^ (k * (k + 1) / 2) / qPochFin (r ^ 4) (r ^ 4) k ^ 2 * t⁻¹ ^ (k + 1))) ∧
    (Summable fun k : ℕ =>
        (-1) ^ k * (r ^ 4) ^ (k * (k + 1) / 2) / qPochFin (r ^ 4) (r ^ 4) k ^ 2 * t⁻¹ ^ (k + 1)) ∧
    pochInf (r ^ 4) (r ^ 4) ^ 2 *
      ∑' k : ℕ, (-1) ^ (k + 1) * (r ^ 4) ^ (k * (k + 1) / 2) * cCoef (r ^ 4) k * t ^ k =
    jacobiTheta t⁻¹ (r ^ 4) * ∑' k : ℕ, (harm (r ^ 4) k - 2 * lambertSum (r ^ 4)) *
        ((-1) ^ k * (r ^ 4) ^ (k * (k + 1) / 2) / qPochFin (r ^ 4) (r ^ 4) k ^ 2 * t⁻¹ ^ (k + 1)) -
      thetaPrime t⁻¹ (r ^ 4) * ∑' k : ℕ,
        ((-1) ^ k * (r ^ 4) ^ (k * (k + 1) / 2) / qPochFin (r ^ 4) (r ^ 4) k ^ 2 * t⁻¹ ^ (k + 1)) := by
  have qPochFin_eq : ∀ (q : ℂ) (k : ℕ), qPochFin q q k = qPoch q k := prod_one_sub_mul_pow
  have theta_term : ∀ {r : ℂ} (x : ℂ) (k : ℤ),
      jacobiThetaTerm x (r ^ 4) k = (-1) ^ k * r ^ (2 * k ^ 2 + 2 * k) * x ^ k :=
    fun x k => theta_summand_pow_four _ x k
  have hq := norm_pow_four_lt hr
  have hs0 := inv_ne_zero ht
  obtain ⟨K, h1, hK⟩ := exists_inv_bound hq
  obtain ⟨C, h0, hC⟩ := harm_bound hq
  set u : ℤ → ℂ := fun j => (-1) ^ j * r ^ (2 * j ^ 2 + 2 * j) * t⁻¹ ^ j with hu
  set g : ℕ → ℂ := fun k => (-1) ^ k * (r ^ 4) ^ (k * (k + 1) / 2) / qPochFin (r ^ 4) (r ^ 4) k ^ 2 * t⁻¹ ^ (k + 1) with hg
  have g' : ∀ k, g k = (-1) ^ k * r ^ (2 * (k : ℤ) ^ 2 + 2 * k) * ((qPoch (r ^ 4) k)⁻¹) ^ 2 * t⁻¹ ^ (k + 1) := by
    intro k; simp only [hg]; rw [pow_four_pow_tri, qPochFin_eq, div_eq_mul_inv, ← inv_pow (qPoch (r ^ 4) k)]
  have sθ := summable_theta hr0 hr 2 2 two_pos hs0
  have m1 : ∀ j : ℤ, ‖(-1 : ℂ) ^ j‖ = 1 := fun j => by rw [norm_zpow, norm_neg, norm_one, one_zpow]
  have un : ∀ j, ‖u j‖ = ‖r ^ (2 * j ^ 2 + 2 * j) * t⁻¹ ^ j‖ := fun j => by
    simp only [hu]; rw [mul_assoc, norm_mul, m1, one_mul]
  have su : Summable fun j => ‖u j‖ := by
    refine Summable.of_nonneg_of_le (fun _ => norm_nonneg _) (fun j => ?_) sθ
    rw [un]; exact le_mul_of_one_le_left (norm_nonneg _) (by linarith [(Nat.cast_nonneg j.natAbs : (0:ℝ) ≤ _)])
  have su' : Summable fun j : ℤ => ‖(j : ℂ) * u j‖ := by
    refine Summable.of_nonneg_of_le (fun _ => norm_nonneg _) (fun j => ?_) sθ
    rw [norm_mul, un, Complex.norm_intCast]
    refine mul_le_mul_of_nonneg_right ?_ (norm_nonneg _)
    have : |(j : ℝ)| = j.natAbs := by rw [Nat.cast_natAbs, Int.cast_abs]
    rw [this]; linarith
  have sθn := sθ.comp_injective (Nat.cast_injective (R := ℤ))
  have gn : ∀ k, ‖g k‖ ≤ K ^ 2 * ‖t⁻¹‖ * ‖r ^ (2 * (k : ℤ) ^ 2 + 2 * k) * t⁻¹ ^ (k : ℤ)‖ := by
    intro k
    rw [g', mul_assoc, mul_assoc, norm_mul, norm_pow, norm_neg, norm_one, one_pow, one_mul, norm_mul, norm_mul,
      norm_mul, zpow_natCast, pow_succ t⁻¹ k, norm_mul (t⁻¹ ^ k), norm_pow (qPoch (r ^ 4) k)⁻¹]
    calc _ ≤ ‖r ^ (2 * (k : ℤ) ^ 2 + 2 * k)‖ * (K ^ 2 * (‖t⁻¹ ^ k‖ * ‖t⁻¹‖)) := by gcongr; exact hK k
      _ = _ := by ring
  have sg : Summable fun k => ‖g k‖ := by
    refine Summable.of_nonneg_of_le (fun _ => norm_nonneg _) (fun k => (gn k).trans ?_) (sθn.mul_left (K ^ 2 * ‖t⁻¹‖))
    simp only [Function.comp_apply, Int.natAbs_natCast]
    refine mul_le_mul_of_nonneg_left (le_mul_of_one_le_left (norm_nonneg _) (by linarith [(Nat.cast_nonneg k : (0:ℝ) ≤ _)])) (by positivity)
  have sg' : Summable fun k => ‖(harm (r ^ 4) k - 2 * lambertSum (r ^ 4)) * g k‖ := by
    refine Summable.of_nonneg_of_le (fun _ => norm_nonneg _) (fun k => ?_)
      (sθn.mul_left ((C + ‖2 * lambertSum (r ^ 4)‖) * (K ^ 2 * ‖t⁻¹‖)))
    simp only [Function.comp_apply, Int.natAbs_natCast]
    rw [norm_mul]
    have hk : (0:ℝ) ≤ k := Nat.cast_nonneg k
    have hL := norm_nonneg (2 * lambertSum (r ^ 4))
    have b1 : ‖harm (r ^ 4) k - 2 * lambertSum (r ^ 4)‖ ≤ (C + ‖2 * lambertSum (r ^ 4)‖) * (k + 1) := by
      refine (norm_sub_le _ _).trans ?_
      nlinarith [hC k, mul_nonneg hL hk]
    calc _ ≤ ((C + ‖2 * lambertSum (r ^ 4)‖) * (k + 1)) * (K ^ 2 * ‖t⁻¹‖ * ‖r ^ (2 * (k : ℤ) ^ 2 + 2 * k) * t⁻¹ ^ (k : ℤ)‖) :=
          mul_le_mul b1 (gn k) (norm_nonneg _) (by positivity)
      _ = _ := by ring
  refine ⟨sg'.of_norm, sg.of_norm, ?_⟩
  have eθ : jacobiTheta t⁻¹ (r ^ 4) = ∑' j, u j := tsum_congr fun j => theta_term _ j
  have eθ' : thetaPrime t⁻¹ (r ^ 4) = ∑' j : ℤ, (j : ℂ) * u j := tsum_congr fun j => by rw [theta_term]
  obtain ⟨c1, e1⟩ := tsum_mul_tsum_shift su sg'
  obtain ⟨c2, e2⟩ := tsum_mul_tsum_shift su' sg
  rw [eθ, eθ', e1, e2, ← c1.prod.tsum_sub c2.prod]
  have term : ∀ m : ℤ, (∑' k : ℕ, u (m - k) * ((harm (r ^ 4) k - 2 * lambertSum (r ^ 4)) * g k)) -
      ∑' k : ℕ, ((m - k : ℤ) : ℂ) * u (m - k) * g k =
      (-1) ^ m * t⁻¹ ^ (m + 1) * r ^ (2 * m ^ 2 + 2 * m) * bilateralSum r (-m - 1) := by
    intro m
    rw [← (c1.prod_factor m).tsum_sub (c2.prod_factor m), bilateralSum, ← tsum_mul_left]
    refine tsum_congr fun k => ?_
    dsimp only
    have a1 : (-1 : ℂ) ^ (m - k) * (-1) ^ k = (-1) ^ m := by
      rw [← zpow_natCast (-1 : ℂ) k, ← zpow_add₀ (by norm_num)]; congr 1; ring
    have a2 : t⁻¹ ^ (m - k) * t⁻¹ ^ (k + 1) = t⁻¹ ^ (m + 1) := by
      rw [← zpow_natCast t⁻¹ (k + 1), ← zpow_add₀ hs0]; congr 1; push_cast; ring
    have a3 : r ^ (2 * (m - k) ^ 2 + 2 * (m - k)) * r ^ (2 * (k : ℤ) ^ 2 + 2 * k) =
        r ^ (2 * m ^ 2 + 2 * m) * r ^ (4 * (k : ℤ) ^ 2 + 4 * k + 4 * (-m - 1) * k) := by
      rw [← zpow_add₀ hr0, ← zpow_add₀ hr0]; congr 1; ring
    rw [g' k]
    simp only [hu, bilateralTerm, logWeight]
    rw [← a1, ← a2]
    push_cast
    linear_combination ((-1) ^ (m - k) * (-1) ^ k * (t⁻¹ ^ (m - k) * t⁻¹ ^ (k + 1)) * ((qPoch (r ^ 4) k)⁻¹) ^ 2 *
      (harm (r ^ 4) k - 2 * lambertSum (r ^ 4) - (m - k))) * a3
  rw [tsum_congr term]
  -- only m = -n-1 with n ≥ 0 contributes
  have hinj : Function.Injective fun n : ℕ => -(n : ℤ) - 1 := fun a b h => by simpa using h
  rw [← hinj.tsum_eq, ← tsum_mul_left]
  · refine tsum_congr fun n => ?_
    have h := (bilateralSum_eq hr0 hr).1 n
    rw [show -(-(n : ℤ) - 1) - 1 = n by ring, h, pow_four_pow_tri,
      show 2 * (-(n : ℤ) - 1) ^ 2 + 2 * (-n - 1) = 2 * (n : ℤ) ^ 2 + 2 * n by ring,
      show -(n : ℤ) - 1 + 1 = -n by ring, zpow_neg, inv_zpow, inv_inv, zpow_natCast,
      MathlibExt.QPochhammerTheta.neg_one_zpow_neg_sub_one, zpow_natCast]
    ring
  · intro m hm
    by_contra hc
    refine hm ?_
    have hm0 : 0 ≤ m := by
      by_contra h
      exact hc ⟨(-m - 1).toNat, by simp only; omega⟩
    obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le hm0
    have h := (bilateralSum_eq hr0 hr).2 n
    dsimp only
    rw [show -((n : ℕ) : ℤ) - 1 = -(n + 1 : ℕ) by push_cast; ring, h, mul_zero]

end QOU.QCalculus.GaroufalidisWheelerConnection
