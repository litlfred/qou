import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Means of additive functions of a word

Weigh a word `w : Fin n → A` by `∏ᵢ x(wᵢ)`, with `x ≥ 0` of total `X ≤ 1`. For `g : A → R` the sum
over all words of `∑ᵢ g(wᵢ)` is at most `n ∑ x g` when `g ≥ 0` (`sum_words_add_le`).
-/

set_option autoImplicit false

open Finset

namespace WordMoments

variable {A R : Type*} [Fintype A] [CommRing R]

/-- Split off the first letter. -/
theorem sum_words_succ {n : ℕ} (F : (Fin (n + 1) → A) → R) :
    ∑ w, F w = ∑ a, ∑ w : Fin n → A, F (Fin.cons a w) := by
  rw [← (Fin.consEquiv fun _ => A).sum_comp F, Fintype.sum_prod_type]
  rfl

theorem sum_words_prod (x : A → R) (n : ℕ) :
    ∑ w : Fin n → A, ∏ i, x (w i) = (∑ a, x a) ^ n := (Fintype.sum_pow x n).symm

theorem sum_words_add_succ (x g : A → R) (n : ℕ) :
    ∑ w : Fin (n + 1) → A, (∏ i, x (w i)) * ∑ i, g (w i) =
      (∑ a, x a * g a) * (∑ a, x a) ^ n +
        (∑ a, x a) * ∑ w : Fin n → A, (∏ i, x (w i)) * ∑ i, g (w i) := by
  rw [sum_words_succ, sum_mul, sum_mul, ← sum_add_distrib]
  refine sum_congr rfl fun a _ => ?_
  rw [← sum_words_prod, mul_sum, mul_sum, ← sum_add_distrib]
  refine sum_congr rfl fun w _ => ?_
  simp only [Fin.prod_univ_succ, Fin.sum_univ_succ, Fin.cons_zero, Fin.cons_succ]
  ring

variable [LinearOrder R] [IsStrictOrderedRing R] {x : A → R}

theorem sum_words_add_le (hx : ∀ a, 0 ≤ x a) (hX : ∑ a, x a ≤ 1) {g : A → R} (hg : ∀ a, 0 ≤ g a)
    (n : ℕ) :
    ∑ w : Fin n → A, (∏ i, x (w i)) * ∑ i, g (w i) ≤ n * ∑ a, x a * g a := by
  have h0 : 0 ≤ ∑ a, x a := sum_nonneg fun a _ => hx a
  have hA : 0 ≤ ∑ a, x a * g a := sum_nonneg fun a _ => mul_nonneg (hx a) (hg a)
  induction n with
  | zero => simp
  | succ n ih =>
    have hE : 0 ≤ ∑ w : Fin n → A, (∏ i, x (w i)) * ∑ i, g (w i) := sum_nonneg fun w _ =>
      mul_nonneg (prod_nonneg fun i _ => hx _) (sum_nonneg fun i _ => hg _)
    rw [sum_words_add_succ]
    have h1 := mul_le_mul_of_nonneg_left (pow_le_one₀ (n := n) h0 hX) hA
    have h2 := mul_le_mul_of_nonneg_right hX hE
    push_cast
    linarith

end WordMoments
