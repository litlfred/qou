import BraidKnotOctonion.QPlancherelDefectSums

/-!
# Letter counts of a random word

For words of length `n` over `0, …, m-1` with geometric letter weights, `0 < q < 1`, the number `Nᵢ`
of letters `i < m` satisfies `E (Nᵢ - n (1 - q) qⁱ)² ≤ n + n² q^{2m}` (`sum_words_count_sq_le`), and
the row `λᵢ` of the insertion shape differs from `Nᵢ` by at most the defect of the word
(`abs_rowLen_sub_count_le_defect`).
-/

set_option autoImplicit false

open Finset QOU.Mathlib Schensted

namespace QOU.QPlancherelProcess

variable {A : Type*} [CommRing A] [LinearOrder A] [IsStrictOrderedRing A]

theorem count_letters {n m : ℕ} (w : Fin n → Fin m) (i : ℕ) :
    (letters w).count i = ∑ j, if (w j : ℕ) = i then 1 else 0 := by
  rw [← sum_map_letters w fun a => if a = i then 1 else 0]
  induction letters w with
  | nil => rfl
  | cons a l ih => rw [List.count_cons, List.map_cons, List.sum_cons, ih, add_comm]; simp

/-- A row differs from a letter count by at most the defect. -/
theorem abs_rowLen_sub_count_le_defect {n m : ℕ} (w : Fin n → Fin m) (i : ℕ) :
    |((wordShape w).1.rowLen i : A) - (letters w).count i| ≤ defect A w := by
  have h := abs_rowLen_sub_count_le (letters w) i
  rw [defect, wordShape]
  generalize (letters w).sum = S at h ⊢
  exact_mod_cast h

/-- The second moment of a letter count. -/
theorem sum_words_count_sq_le {q : A} (h0 : 0 < q) (h1 : q < 1) (n m i : ℕ) (hi : i < m) :
    ∑ w : Fin n → Fin m, wordWeight q w * ((letters w).count i - n * letterWeight q i) ^ 2 ≤
      n + (n : A) ^ 2 * (q ^ m) ^ 2 := by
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

end QOU.QPlancherelProcess
