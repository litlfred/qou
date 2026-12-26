import QOU.Transcendental.Probability.QPlancherelTransfer

/-!
# The mean deviation of a row

For `0 < q < 1` and a row index `i ≥ 0`, under the q-Plancherel measure
`E |λᵢ - n (1 - q) qⁱ| ≤ √n + defectMean q n`, and `defectMean q n = O(log n)`.

The row differs from the number of letters `i` by at most the defect, and that number has mean
`n (1 - q) qⁱ` and variance at most `n`.

Archimedean step: T3 sum_qPlancherel_abs_rowLen_le

Reference: V. Féray, P.-L. Méliot, *Asymptotics of q-Plancherel measures*, arXiv 1001.2180v2.
-/

set_option autoImplicit false

open Finset Filter Topology QOU.Mathlib Schensted

namespace QOU.QPlancherelProcess

theorem count_letters {n m : ℕ} (w : Fin n → Fin m) (i : ℕ) :
    (letters w).count i = ∑ j, if (w j : ℕ) = i then 1 else 0 := by
  rw [← sum_map_letters w fun a => if a = i then 1 else 0]
  induction letters w with
  | nil => rfl
  | cons a l ih => rw [List.count_cons, List.map_cons, List.sum_cons, ih, add_comm]; simp

/-- A row differs from a letter count by at most the defect. -/
theorem abs_rowLen_sub_count_le_defect {n m : ℕ} (w : Fin n → Fin m) (i : ℕ) :
    |((wordShape w).1.rowLen i : ℝ) - (letters w).count i| ≤ defect w := by
  have h := abs_rowLen_sub_count_le (letters w) i
  rw [defect, wordShape]
  generalize (letters w).sum = S at h ⊢
  exact_mod_cast h

/-- The second moment of a letter count. -/
theorem sum_words_count_sq_le {q : ℝ} (h0 : 0 < q) (h1 : q < 1) (n m i : ℕ) (hi : i < m) :
    ∑ w : Fin n → Fin m, wordWeight q w * ((letters w).count i - n * letterWeight q i) ^ 2 ≤
      n + (n : ℝ) ^ 2 * (q ^ m) ^ 2 := by
  have hp0 := letterWeight_nonneg h0 h1 i
  have hsum := sum_letterWeight q m
  have hle := sum_letterWeight_le h0 m
  have hpi : letterWeight q i ≤ 1 := (single_le_sum (f := fun a : Fin m => letterWeight q a)
    (fun a _ => letterWeight_nonneg h0 h1 a) (mem_univ ⟨i, hi⟩)).trans hle
  have h := WordMoments.sum_words_sq_le (x := fun a : Fin m => letterWeight q a)
    (fun a => letterWeight_nonneg h0 h1 a) hle
    (fun a => (if (a : ℕ) = i then 1 else 0) - letterWeight q i) n
  have hA : ∑ a : Fin m, letterWeight q a * ((if (a : ℕ) = i then 1 else 0) - letterWeight q i) =
      letterWeight q i * q ^ m := by
    simp only [mul_sub, sum_sub_distrib, ← sum_mul, hsum]
    rw [sum_eq_single (⟨i, hi⟩ : Fin m) (fun a _ ha => by
      rw [if_neg fun e => ha (Fin.ext e), mul_zero]) fun h => (h (mem_univ _)).elim]
    simp only [if_true]
    ring
  have hB : ∑ a : Fin m, letterWeight q a *
      ((if (a : ℕ) = i then 1 else 0) - letterWeight q i) ^ 2 ≤ 1 := by
    refine le_trans (sum_le_sum fun a _ => ?_) hle
    refine mul_le_of_le_one_right (letterWeight_nonneg h0 h1 a) ?_
    split_ifs <;> nlinarith
  refine le_trans (le_of_eq (sum_congr rfl fun w _ => ?_)) (h.trans (add_le_add ?_ ?_))
  · rw [wordWeight, count_letters]
    congr 2
    push_cast
    rw [sum_sub_distrib, sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul]
  · exact mul_le_of_le_one_right (Nat.cast_nonneg _) hB
  · refine mul_le_mul_of_nonneg_left ?_ (sq_nonneg _)
    rw [hA]
    have hqm := pow_nonneg h0.le m
    exact pow_le_pow_left₀ (mul_nonneg hp0 hqm) (mul_le_of_le_one_left hqm hpi) 2

/-- **The mean deviation of a row** from `n (1 - q) qⁱ`. -/
-- Ref: [feray-meliot2012] Theorem 1
theorem sum_qPlancherel_abs_rowLen_le {q : ℝ} (h0 : 0 < q) (h1 : q < 1) {n : ℕ} (hn : 0 < n)
    (i : ℕ) :
    ∑ μ : Level n, qPlancherel q μ.1 * |(μ.1.rowLen i : ℝ) - n * letterWeight q i| ≤
      √n + defectMean q n := by
  have hs : 0 < √(n : ℝ) := Real.sqrt_pos.mpr (Nat.cast_pos.mpr hn)
  have hss : √(n : ℝ) * √n = n := Real.mul_self_sqrt (Nat.cast_nonneg n)
  have hq := tendsto_pow_atTop_nhds_zero_of_lt_one h0.le h1
  have hU : Tendsto (fun m : ℕ => ((n + (n : ℝ) ^ 2 * (q ^ m) ^ 2) / √n + √n) / 2 +
      (n * (q / (1 - q)) - ∑ w : Fin n → Fin m, wordWeight q w •
        (QOU.QBeta.WenzlWeight.nPart (wordShape w).1 : ℝ))) atTop (𝓝 (√n + defectMean q n)) := by
    refine Tendsto.add ?_ (tendsto_defect_bound h0 h1 n)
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
  have hd := sum_words_defect_le h0 h1 n m
  have hW : ∑ w : Fin n → Fin m, wordWeight q w ≤ 1 := by
    rw [sum_wordWeight]
    exact pow_le_one₀ (sub_nonneg.mpr (pow_le_one₀ h0.le h1.le))
      (sub_le_self _ (pow_nonneg h0.le _))
  calc ∑ w : Fin n → Fin m, wordWeight q w • |((wordShape w).1.rowLen i : ℝ) - n * letterWeight q i|
      ≤ ∑ w : Fin n → Fin m, (wordWeight q w * ((letters w).count i - n * letterWeight q i) ^ 2 *
          (√n)⁻¹ / 2 + wordWeight q w * √n / 2 + wordWeight q w * defect w) := by
        refine sum_le_sum fun w _ => ?_
        have hw := wordWeight_nonneg h0 h1 w
        have h1 := abs_rowLen_sub_count_le_defect w i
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
          ∑ w : Fin n → Fin m, wordWeight q w * defect w := by
        simp only [sum_add_distrib, sum_mul, sum_div]
    _ ≤ _ := by
        have h6 := mul_le_mul_of_nonneg_right hsq (inv_nonneg.mpr hs.le)
        have h7 := mul_le_mul_of_nonneg_right hW hs.le
        rw [div_eq_mul_inv _ √(n : ℝ)]
        linarith

end QOU.QPlancherelProcess
