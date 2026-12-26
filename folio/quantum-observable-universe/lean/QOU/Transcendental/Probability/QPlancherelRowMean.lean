import BraidKnotOctonion.QPlancherelLetterCounts
import QOU.Transcendental.Probability.QPlancherelWordLimit

/-!
# The mean deviation of a row

For `0 < q < 1` and a row index `i ≥ 0`, the mean of `|λᵢ - n (1 - q) qⁱ|` under the q-Plancherel
measure is at most `√n` plus the mean defect, which is `O(log n)`.

The row differs from the number of letters `i` by at most the defect, and that number has mean
`n (1 - q) qⁱ` and variance at most `n`.

Archimedean step: T3 sum_qPlancherel_abs_rowLen_le

Reference: V. Féray, P.-L. Méliot, *Asymptotics of q-Plancherel measures*, arXiv 1001.2180v2.
-/

set_option autoImplicit false

open Finset Filter Topology QOU.Mathlib Schensted

namespace QOU.QPlancherelProcess

/-- **The mean deviation of a row** from `n (1 - q) qⁱ`. -/
-- Ref: [feray-meliot2012] Theorem 1
theorem sum_qPlancherel_abs_rowLen_le {q : ℝ} (h0 : 0 < q) (h1 : q < 1) {n : ℕ} (hn : 0 < n)
    (i : ℕ) :
    ∑ μ : Level n, qPlancherel q μ.1 * |(μ.1.rowLen i : ℝ) - n * letterWeight q i| ≤
      √n + defectMean q (1 - q)⁻¹ n := by
  have hr : (1 - q)⁻¹ * (1 - q) = 1 := inv_mul_cancel₀ (sub_pos.mpr h1).ne'
  have hD : Tendsto (fun m => n * (q * (1 - q)⁻¹) -
      ∑ w : Fin n → Fin m, wordWeight q w • (QOU.QBeta.WenzlWeight.nPart (wordShape w).1 : ℝ))
        atTop (𝓝 (defectMean q (1 - q)⁻¹ n)) :=
    (tendsto_sum_words h0 h1 fun μ : Level n =>
      (QOU.QBeta.WenzlWeight.nPart μ.1 : ℝ)).const_sub _
  have hs : 0 < √(n : ℝ) := Real.sqrt_pos.mpr (Nat.cast_pos.mpr hn)
  have hss : √(n : ℝ) * √n = n := Real.mul_self_sqrt (Nat.cast_nonneg n)
  have hq := tendsto_pow_atTop_nhds_zero_of_lt_one h0.le h1
  have hU : Tendsto (fun m : ℕ => ((n + (n : ℝ) ^ 2 * (q ^ m) ^ 2) / √n + √n) / 2 +
      (n * (q * (1 - q)⁻¹) - ∑ w : Fin n → Fin m, wordWeight q w •
        (QOU.QBeta.WenzlWeight.nPart (wordShape w).1 : ℝ))) atTop
          (𝓝 (√n + defectMean q (1 - q)⁻¹ n)) := by
    refine Tendsto.add ?_ hD
    have h := ((((((hq.pow 2).const_mul ((n : ℝ) ^ 2)).const_add (n : ℝ)).div_const √n).add_const
      √n).div_const 2)
    convert h using 2
    have : (n : ℝ) / √n = √n := by rw [div_eq_iff hs.ne', hss]
    simp only [ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, mul_zero, add_zero, this]
    ring
  refine le_of_tendsto_of_tendsto (tendsto_sum_words h0 h1 fun μ : Level n =>
    |(μ.1.rowLen i : ℝ) - n * letterWeight q i|) hU ?_
  filter_upwards [eventually_gt_atTop i] with m hm
  have hsq := sum_words_count_sq_le h0 h1 n m i hm
  have hd := sum_words_defect_le h0 h1 hr n m
  have hW : ∑ w : Fin n → Fin m, wordWeight q w ≤ 1 := by
    rw [sum_wordWeight]
    exact pow_le_one₀ (sub_nonneg.mpr (pow_le_one₀ h0.le h1.le))
      (sub_le_self _ (pow_nonneg h0.le _))
  calc ∑ w : Fin n → Fin m, wordWeight q w • |((wordShape w).1.rowLen i : ℝ) - n * letterWeight q i|
      ≤ ∑ w : Fin n → Fin m, (wordWeight q w * ((letters w).count i - n * letterWeight q i) ^ 2 *
          (√n)⁻¹ / 2 + wordWeight q w * √n / 2 + wordWeight q w * defect ℝ w) := by
        refine sum_le_sum fun w _ => ?_
        have hw := wordWeight_nonneg h0 h1 w
        have h1 := abs_rowLen_sub_count_le_defect (A := ℝ) w i
        have h2 := abs_sub_le ((wordShape w).1.rowLen i : ℝ) ((letters w).count i)
          (n * letterWeight q i)
        generalize ((letters w).count i : ℝ) - n * letterWeight q i = y at h2 ⊢
        have h3 : |y| ≤ y ^ 2 * (√n)⁻¹ / 2 + √n / 2 := by
          rw [← sq_abs]
          have h4 := mul_nonneg (sq_nonneg (|y| - √n)) (inv_nonneg.mpr hs.le)
          have h5 : (|y| - √n) ^ 2 * (√(n : ℝ))⁻¹ = |y| ^ 2 * (√n)⁻¹ - 2 * |y| + √n := by
            field_simp; ring
          linarith
        rw [smul_eq_mul]
        refine (mul_le_mul_of_nonneg_left (h2.trans (add_le_add h1 h3)) hw).trans (le_of_eq ?_)
        ring
    _ = (∑ w : Fin n → Fin m, wordWeight q w * ((letters w).count i - n * letterWeight q i) ^ 2) *
          (√n)⁻¹ / 2 + (∑ w : Fin n → Fin m, wordWeight q w) * √n / 2 +
          ∑ w : Fin n → Fin m, wordWeight q w * defect ℝ w := by
        simp only [sum_add_distrib, sum_mul, sum_div]
    _ ≤ _ := by
        have h6 := mul_le_mul_of_nonneg_right hsq (inv_nonneg.mpr hs.le)
        have h7 := mul_le_mul_of_nonneg_right hW hs.le
        rw [div_eq_mul_inv _ √(n : ℝ)]
        simp only [smul_eq_mul]
        linarith

end QOU.QPlancherelProcess
