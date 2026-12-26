import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Moments of additive functions of a word

Weigh a word `w : Fin n → A` by `∏ᵢ x(wᵢ)`, with `x ≥ 0` of total `X ≤ 1`. For `g : A → R` the sum
over all words of `∑ᵢ g(wᵢ)` is at most `n ∑ x g` when `g ≥ 0` (`sum_words_add_le`), and the sum of
its square is at most `n ∑ x g² + n² (∑ x g)²` (`sum_words_sq_le`).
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

theorem sum_words_sq_succ (x g : A → R) (n : ℕ) :
    ∑ w : Fin (n + 1) → A, (∏ i, x (w i)) * (∑ i, g (w i)) ^ 2 =
      (∑ a, x a * g a ^ 2) * (∑ a, x a) ^ n +
        2 * ((∑ a, x a * g a) * ∑ w : Fin n → A, (∏ i, x (w i)) * ∑ i, g (w i)) +
        (∑ a, x a) * ∑ w : Fin n → A, (∏ i, x (w i)) * (∑ i, g (w i)) ^ 2 := by
  rw [sum_words_succ, sum_mul, sum_mul, sum_mul, mul_sum, ← sum_add_distrib, ← sum_add_distrib]
  refine sum_congr rfl fun a _ => ?_
  rw [← sum_words_prod, mul_sum, mul_sum, mul_sum, mul_sum, ← sum_add_distrib, ← sum_add_distrib]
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

theorem sum_words_mul_add_mem (hx : ∀ a, 0 ≤ x a) (hX : ∑ a, x a ≤ 1) (g : A → R) (n : ℕ) :
    0 ≤ (∑ a, x a * g a) * ∑ w : Fin n → A, (∏ i, x (w i)) * ∑ i, g (w i) ∧
      (∑ a, x a * g a) * ∑ w : Fin n → A, (∏ i, x (w i)) * ∑ i, g (w i) ≤
        n * (∑ a, x a * g a) ^ 2 := by
  have h0 : 0 ≤ ∑ a, x a := sum_nonneg fun a _ => hx a
  induction n with
  | zero => simp
  | succ n ih =>
    rw [sum_words_add_succ]
    generalize ∑ w : Fin n → A, (∏ i, x (w i)) * ∑ i, g (w i) = E at ih ⊢
    generalize ∑ a, x a * g a = B at ih ⊢
    generalize ∑ a, x a = X at h0 hX ⊢
    have h1 := mul_nonneg (sq_nonneg B) (pow_nonneg h0 n)
    have h2 := mul_le_mul_of_nonneg_left (pow_le_one₀ (n := n) h0 hX) (sq_nonneg B)
    have h3 := mul_nonneg h0 ih.1
    have h4 := mul_le_mul_of_nonneg_right hX ih.1
    have e : B * (B * X ^ n + X * E) = B ^ 2 * X ^ n + X * (B * E) := by ring
    rw [e]
    push_cast
    exact ⟨by linarith, by linarith [ih.2]⟩

theorem sum_words_sq_le (hx : ∀ a, 0 ≤ x a) (hX : ∑ a, x a ≤ 1) (g : A → R) (n : ℕ) :
    ∑ w : Fin n → A, (∏ i, x (w i)) * (∑ i, g (w i)) ^ 2 ≤
      n * ∑ a, x a * g a ^ 2 + (n : R) ^ 2 * (∑ a, x a * g a) ^ 2 := by
  have h0 : 0 ≤ ∑ a, x a := sum_nonneg fun a _ => hx a
  have hA : 0 ≤ ∑ a, x a * g a ^ 2 := sum_nonneg fun a _ => mul_nonneg (hx a) (sq_nonneg _)
  induction n with
  | zero => simp
  | succ n ih =>
    have hE : 0 ≤ ∑ w : Fin n → A, (∏ i, x (w i)) * (∑ i, g (w i)) ^ 2 := sum_nonneg fun w _ =>
      mul_nonneg (prod_nonneg fun i _ => hx _) (sq_nonneg _)
    rw [sum_words_sq_succ]
    have h1 := mul_le_mul_of_nonneg_left (pow_le_one₀ (n := n) h0 hX) hA
    have h2 := mul_le_mul_of_nonneg_right hX hE
    have h3 := (sum_words_mul_add_mem hx hX g n).2
    have h4 := sq_nonneg (∑ a, x a * g a)
    push_cast
    linarith

end WordMoments
