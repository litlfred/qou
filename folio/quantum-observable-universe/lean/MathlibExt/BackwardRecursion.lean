import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Tactic

/-!
# A backward recursion

If each term of a finite sequence is at most a constant plus a multiple of the sum of the later
terms, then all terms are at most a multiple of the constant.
-/

namespace MathlibExt.GramCoordinates

open Finset

/-- A backward recursion: numbers that are bounded by the later ones are bounded. -/
theorem exists_backward_bound (N : ℕ) {c : ℝ} (hc : 0 ≤ c) : ∃ C, 0 ≤ C ∧ ∀ (a : ℕ → ℝ) (B : ℝ),
    0 ≤ B → (∀ i < N, 0 ≤ a i) → (∀ i < N, a i ≤ B + c * ∑ j ∈ Ioo i N, a j) →
      ∀ i < N, a i ≤ C * B := by
  have h (n : ℕ) : ∃ C, 0 ≤ C ∧ ∀ (a : ℕ → ℝ) (B : ℝ),
      0 ≤ B → (∀ i < N, 0 ≤ a i) → (∀ i < N, a i ≤ B + c * ∑ j ∈ Ioo i N, a j) →
        ∀ i < N, N ≤ i + n → a i ≤ C * B := by
    induction n with
    | zero => exact ⟨0, le_rfl, fun a B _ _ _ i hi hn => absurd hn (by omega)⟩
    | succ n ih =>
      obtain ⟨C, hC, h⟩ := ih
      refine ⟨1 + c * (N * C), by positivity, fun a B hB ha hr i hi hn => ?_⟩
      have h₁ : ∑ j ∈ Ioo i N, a j ≤ N * (C * B) := by
        refine (sum_le_card_nsmul _ _ (C * B) fun j hj => ?_).trans ?_
        · rw [mem_Ioo] at hj
          exact h a B hB ha hr j hj.2 (by omega)
        · rw [nsmul_eq_mul, Nat.card_Ioo]
          refine mul_le_mul_of_nonneg_right ?_ (mul_nonneg hC hB)
          exact_mod_cast (by omega : N - i - 1 ≤ N)
      calc a i ≤ B + c * ∑ j ∈ Ioo i N, a j := hr i hi
        _ ≤ B + c * (N * (C * B)) := by gcongr
        _ = _ := by ring
  obtain ⟨C, hC, h⟩ := h N
  exact ⟨C, hC, fun a B hB ha hr i hi => h a B hB ha hr i hi (by omega)⟩

end MathlibExt.GramCoordinates
