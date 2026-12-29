import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic

/-!
# A lower bound for a sum of partial products

Let `F 0, F 1, …` be in an ordered commutative ring, with `|F j| ≤ 1` for `j < i` and `F j > 0` for
`i ≤ j < N - 1`. Then every partial product `∏_{j < K} F j` with `i ≤ K < N` bounds the sum
`∑_{k < N} ∏_{j < k} F j` from below in absolute value, up to `N`: the terms from `i` on all have
the same sign, and the earlier ones are at most `1`.
-/

set_option autoImplicit false

open Finset

namespace MathlibExt.PartialProducts

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

theorem abs_prod_sub_le_abs_sum {F : ℕ → R} {N i K : ℕ} (hK : K < N) (hiK : i ≤ K)
    (h1 : ∀ j < i, |F j| ≤ 1) (h2 : ∀ j, i ≤ j → j + 1 < N → 0 < F j) :
    |∏ j ∈ range K, F j| - N ≤ |∑ k ∈ range N, ∏ j ∈ range k, F j| := by
  have hiN : i ≤ N := by omega
  have hposk : ∀ k ∈ Ico i N, 0 < ∏ j ∈ Ico i k, F j := by
    intro k hk
    rw [mem_Ico] at hk
    refine prod_pos fun j hj => ?_
    rw [mem_Ico] at hj
    exact h2 j hj.1 (by omega)
  have hsplit : ∑ k ∈ range N, ∏ j ∈ range k, F j = ∑ k ∈ range i, ∏ j ∈ range k, F j +
      (∏ j ∈ range i, F j) * ∑ k ∈ Ico i N, ∏ j ∈ Ico i k, F j := by
    rw [← sum_range_add_sum_Ico _ hiN, mul_sum]
    congr 1
    exact sum_congr rfl fun k hk => (prod_range_mul_prod_Ico _ (mem_Ico.1 hk).1).symm
  have h3 : |∑ k ∈ range i, ∏ j ∈ range k, F j| ≤ N := by
    refine (abs_sum_le_sum_abs _ _).trans ?_
    refine (sum_le_sum (g := fun _ => (1 : R)) fun k hk => ?_).trans ?_
    · rw [abs_prod]
      exact prod_le_one₀ (fun _ _ => abs_nonneg _) fun j hj =>
        h1 j ((mem_range.1 hj).trans (mem_range.1 hk))
    · simp only [sum_const, card_range, nsmul_eq_mul, mul_one]
      exact_mod_cast hiN
  have h4 : |∏ j ∈ range K, F j| ≤
      |(∏ j ∈ range i, F j) * ∑ k ∈ Ico i N, ∏ j ∈ Ico i k, F j| := by
    have hKm : K ∈ Ico i N := mem_Ico.2 ⟨hiK, hK⟩
    rw [← prod_range_mul_prod_Ico _ hiK, abs_mul, abs_mul, abs_of_pos (hposk K hKm),
      abs_of_nonneg (sum_nonneg fun k hk => (hposk k hk).le)]
    exact mul_le_mul_of_nonneg_left
      (single_le_sum (f := fun k => ∏ j ∈ Ico i k, F j) (fun k hk => (hposk k hk).le) hKm)
      (abs_nonneg _)
  rw [hsplit]
  have h5 := abs_sub_abs_le_abs_sub
    ((∏ j ∈ range i, F j) * ∑ k ∈ Ico i N, ∏ j ∈ Ico i k, F j)
    (-∑ k ∈ range i, ∏ j ∈ range k, F j)
  rw [abs_neg, sub_neg_eq_add, add_comm (_ * _)] at h5
  linarith

end MathlibExt.PartialProducts
