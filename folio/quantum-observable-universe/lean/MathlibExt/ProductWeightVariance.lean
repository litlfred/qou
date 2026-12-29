import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Second moments of a sum of independent finite variables, without division

`n` variables take values in a finite type `ι`, with the product weight `∏ e, w e (h e)`, where
`w e ≥ 0` has total mass `W e > 0`. Suppose the second moment of `s X_e + c` is at least `b_e s²`
for every constant `c`. Then the second moment of `s ∑ X_e + c` is at least `(∑ b_e) s²`
(`sum_sq_lower_bound`). Masses are not normalised, so the ring needs no inverses.

The proof adds one variable at a time. For the variable already summed, with mass `W` and first
moment `M`, the identity `W ∑ w (T + x)² = (W ∑ w T² - M²) + (W x + M)²` separates the two.
-/

namespace ProductWeightVariance

open Finset

variable {R ι : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] [Fintype ι]

/-- Joining one more independent variable. -/
theorem add_one {κ : Type*} [Fintype κ] (w' : κ → R) (T : κ → R) (w X : ι → R) {b b' : R}
    (hw : ∀ i, 0 ≤ w i) (hW' : 0 < ∑ k, w' k)
    (h' : ∀ s c, b' * s ^ 2 * ∑ k, w' k ≤ ∑ k, w' k * (s * T k + c) ^ 2)
    (h : ∀ s c, b * s ^ 2 * ∑ i, w i ≤ ∑ i, w i * (s * X i + c) ^ 2) (s c : R) :
    (b + b') * s ^ 2 * ((∑ i, w i) * ∑ k, w' k) ≤
      ∑ i, ∑ k, w i * w' k * (s * (X i + T k) + c) ^ 2 := by
  set W' := ∑ k, w' k with hW'def
  set W := ∑ i, w i with hWdef
  set M := ∑ k, w' k * (s * T k + c) with hM
  set S := ∑ k, w' k * (s * T k + c) ^ 2 with hS
  have hW : 0 ≤ W := sum_nonneg fun i _ => hw i
  -- the variance of the old variable
  have h1 : b' * (W' * s) ^ 2 * W' ≤ W' * (W' * S - M ^ 2) := by
    refine (h' (W' * s) (W' * c - M)).trans (le_of_eq ?_)
    have : ∀ k, w' k * (W' * s * T k + (W' * c - M)) ^ 2 =
        W' ^ 2 * (w' k * (s * T k + c) ^ 2) - 2 * W' * M * (w' k * (s * T k + c)) +
          M ^ 2 * w' k := fun k => by ring
    rw [sum_congr rfl fun k _ => this k, sum_add_distrib, sum_sub_distrib, ← mul_sum, ← mul_sum,
      ← mul_sum, ← hS, ← hM, ← hW'def]
    ring
  have h2 : b' * s ^ 2 * W' ^ 2 ≤ W' * S - M ^ 2 :=
    le_of_mul_le_mul_left (by linarith [h1, show b' * (W' * s) ^ 2 * W' =
      W' * (b' * s ^ 2 * W' ^ 2) by ring]) hW'
  -- the new variable
  have h3 : b * (W' * s) ^ 2 * W ≤ ∑ i, w i * (W' * s * X i + M) ^ 2 := h _ _
  have h4 : W' * ∑ i, ∑ k, w i * w' k * (s * (X i + T k) + c) ^ 2 =
      W * (W' * S - M ^ 2) + ∑ i, w i * (W' * s * X i + M) ^ 2 := by
    have hi : ∀ i, W' * ∑ k, w i * w' k * (s * (X i + T k) + c) ^ 2 =
        w i * (W' * S - M ^ 2) + w i * (W' * s * X i + M) ^ 2 := by
      intro i
      have : ∀ k, w i * w' k * (s * (X i + T k) + c) ^ 2 = w i * (w' k * (s * T k + c) ^ 2) +
          2 * w i * s * X i * (w' k * (s * T k + c)) + w i * (s * X i) ^ 2 * w' k :=
        fun k => by ring
      rw [sum_congr rfl fun k _ => this k, sum_add_distrib, sum_add_distrib, ← mul_sum, ← mul_sum,
        ← mul_sum, ← hS, ← hM, ← hW'def]
      ring
    rw [mul_sum, sum_congr rfl fun i _ => hi i, sum_add_distrib, ← sum_mul]
  refine le_of_mul_le_mul_left ?_ hW'
  rw [h4]
  have h5 := mul_le_mul_of_nonneg_left h2 hW
  have h6 : W' * ((b + b') * s ^ 2 * (W * W')) =
      W * (b' * s ^ 2 * W' ^ 2) + b * (W' * s) ^ 2 * W := by ring
  rw [h6]; exact add_le_add h5 h3

/-- **The second moment of a sum of independent variables, about any constant.** -/
theorem sum_sq_lower_bound (n : ℕ) (w X : Fin n → ι → R) (b : Fin n → R)
    (hw : ∀ e i, 0 ≤ w e i) (hW : ∀ e, 0 < ∑ i, w e i)
    (h : ∀ e s c, b e * s ^ 2 * ∑ i, w e i ≤ ∑ i, w e i * (s * X e i + c) ^ 2) (s c : R) :
    (∑ e, b e) * s ^ 2 * ∑ k : Fin n → ι, ∏ e, w e (k e) ≤
      ∑ k : Fin n → ι, (∏ e, w e (k e)) * (s * (∑ e, X e (k e)) + c) ^ 2 := by
  induction n generalizing s c with
  | zero => simp [sq_nonneg]
  | succ n ih =>
    have hpos : 0 < ∑ k : Fin n → ι, ∏ e, w e.succ (k e) := by
      rw [← Fintype.prod_sum]; exact prod_pos fun e _ => hW e.succ
    have hs : ∀ F : (Fin (n + 1) → ι) → R, ∑ k, F k = ∑ i, ∑ k : Fin n → ι, F (Fin.cons i k) := by
      intro F
      rw [← Fintype.sum_prod_type']
      exact (Fintype.sum_equiv (Fin.consEquiv fun _ => ι) _ _ fun _ => rfl).symm
    have key := add_one (fun k : Fin n → ι => ∏ e, w e.succ (k e))
      (fun k => ∑ e, X e.succ (k e)) (w 0) (X 0) (b := b 0) (b' := ∑ e, b (Fin.succ e))
      (hw 0) hpos (fun s c => ih (fun e => w e.succ) (fun e => X e.succ) (fun e => b e.succ)
        (fun e => hw e.succ) (fun e => hW e.succ) (fun e => h e.succ) s c) (h 0) s c
    rw [hs, hs]
    simp only [Fin.prod_univ_succ, Fin.sum_univ_succ, Fin.cons_zero, Fin.cons_succ]
    rw [show ∑ i, ∑ k : Fin n → ι, w 0 i * ∏ e, w e.succ (k e) =
      (∑ i, w 0 i) * ∑ k : Fin n → ι, ∏ e, w e.succ (k e) from (sum_mul_sum ..).symm]
    exact key

/-- `sum_sq_lower_bound` for variables indexed by any finite type. -/
theorem sum_sq_lower_bound' {S : Type*} [Fintype S] [DecidableEq S] (w X : S → ι → R) (b : S → R)
    (hw : ∀ e i, 0 ≤ w e i) (hW : ∀ e, 0 < ∑ i, w e i)
    (h : ∀ e s c, b e * s ^ 2 * ∑ i, w e i ≤ ∑ i, w e i * (s * X e i + c) ^ 2) (s c : R) :
    (∑ e, b e) * s ^ 2 * ∑ k : S → ι, ∏ e, w e (k e) ≤
      ∑ k : S → ι, (∏ e, w e (k e)) * (s * (∑ e, X e (k e)) + c) ^ 2 := by
  let φ := Fintype.equivFin S
  have key := sum_sq_lower_bound (Fintype.card S) (fun e => w (φ.symm e)) (fun e => X (φ.symm e))
    (fun e => b (φ.symm e)) (fun e => hw _) (fun e => hW _) (fun e => h _) s c
  have hs : ∀ F : (S → ι) → R, ∑ k, F k = ∑ k : Fin (Fintype.card S) → ι, F (k ∘ φ) := fun F =>
    (Fintype.sum_equiv (φ.arrowCongr (Equiv.refl ι)).symm _ _ fun _ => rfl).symm
  have h1 : ∀ k : Fin (Fintype.card S) → ι, ∏ e, w e ((k ∘ φ) e) =
      ∏ e, w (φ.symm e) (k e) := fun k => Fintype.prod_equiv φ _ _ fun e => by simp
  have h2 : ∀ k : Fin (Fintype.card S) → ι, ∑ e, X e ((k ∘ φ) e) =
      ∑ e, X (φ.symm e) (k e) := fun k => Fintype.sum_equiv φ _ _ fun e => by simp
  have h3 : ∑ e, b e = ∑ e, b (φ.symm e) := Fintype.sum_equiv φ _ _ fun e => by simp
  rw [hs, hs, h3]
  simp only [h1, h2]
  exact key

end ProductWeightVariance
