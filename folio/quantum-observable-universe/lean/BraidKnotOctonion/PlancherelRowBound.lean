/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import BraidKnotOctonion.QPlancherelProcess

/-!
# The Plancherel mass of diagrams with bounded rows

Let `dim λ` be the number of standard tableaux of shape `λ`, and let

`rowSum k x n = ∑ (dim λ)²`, over the diagrams `λ` with `n` boxes and `λ_{i+1} ≤ x_i` for `i < k`.

The Plancherel measure gives `λ` the mass `(dim λ)² / n!`, so `rowSum k x n / n!` is the probability
that the first `k` rows are at most `x_0, …, x_{k-1}`. Everything here is stated in `ℕ`, without the
division:

* `sum_dim_sq`: `∑ (dim λ)² = n!` over all diagrams with `n` boxes;
* `rowSum_succ_le`: `rowSum k x (n + 1) ≤ (n + 1) · rowSum k x n`. The probability does not increase
  with the number of boxes.

The reason is the growth of diagrams. Write one factor of `(dim Λ)²` as the sum of `dim λ` over the
diagrams `λ` below `Λ`. If the rows of `Λ` satisfy the bounds, then so do the rows of `λ`. For each
such `λ` the sum of `dim Λ` over all the diagrams `Λ` above it is `(n + 1) dim λ`, and the bounds on
`Λ` only leave out terms.
-/

set_option autoImplicit false

namespace QOU.PlancherelRowBound

open Finset QOU.QPlancherelProcess QOU.Mathlib

/-- The rows `λ_1, …, λ_k` are at most `x_0, …, x_{k-1}`. -/
def RowsLE (k : ℕ) (x : ℕ → ℕ) (μ : YoungDiagram) : Prop := ∀ i < k, μ.rowLen i ≤ x i

instance (k : ℕ) (x : ℕ → ℕ) (μ : YoungDiagram) : Decidable (RowsLE k x μ) :=
  inferInstanceAs (Decidable (∀ i < k, _))

/-- A smaller diagram has smaller rows. -/
theorem RowsLE.of_covers {k : ℕ} {x : ℕ → ℕ} {μ Λ : YoungDiagram} (hΛ : RowsLE k x Λ)
    (h : Covers μ Λ) : RowsLE k x μ := fun i hi => by
  refine le_trans ?_ (hΛ i hi)
  by_contra hlt
  have h1 : (i, Λ.rowLen i) ∈ μ := YoungDiagram.mem_iff_lt_rowLen.mpr (not_le.mp hlt)
  exact lt_irrefl _ (YoungDiagram.mem_iff_lt_rowLen.mp (h.1 h1))

/-- `∑ (dim λ)²` over the diagrams with `n` boxes whose first `k` rows are at most `x`. -/
noncomputable def rowSum (k : ℕ) (x : ℕ → ℕ) (n : ℕ) : ℕ :=
  ∑ μ : Level n with RowsLE k x μ.1, numStandardYoungTableaux μ.1 ^ 2

/-- `dim Λ` is the sum of `dim λ` over the diagrams below `Λ`. -/
theorem dim_eq_sum_below {n : ℕ} (Λ : Level (n + 1)) :
    numStandardYoungTableaux Λ.1
      = ∑ μ : Level n with Covers μ.1 Λ.1, numStandardYoungTableaux μ.1 := by
  rw [sum_covers_corner Λ numStandardYoungTableaux]
  exact numStandardYoungTableaux_branching (by rw [Λ.2]; exact n.succ_pos)

/-- The sum of `dim Λ` over the diagrams above `λ` is `(n + 1) dim λ`. -/
theorem sum_dim_above {n : ℕ} (μ : Level n) :
    ∑ Λ : Level (n + 1) with Covers μ.1 Λ.1, numStandardYoungTableaux Λ.1
      = (n + 1) * numStandardYoungTableaux μ.1 := by
  rw [sum_covers_addable μ numStandardYoungTableaux, sum_subtype_addable_eq_upSum,
    upSum_eq n μ.1 μ.2]

/-- The sum of the squares at `n + 1` boxes, in terms of pairs `λ ↗ Λ`. -/
theorem rowSum_succ (k : ℕ) (x : ℕ → ℕ) (n : ℕ) :
    rowSum k x (n + 1) = ∑ μ : Level n, numStandardYoungTableaux μ.1 *
      ∑ Λ : Level (n + 1) with Covers μ.1 Λ.1,
        if RowsLE k x Λ.1 then numStandardYoungTableaux Λ.1 else 0 := by
  simp only [rowSum, mul_sum, sum_filter]
  rw [sum_comm]
  refine sum_congr rfl fun Λ _ => ?_
  split_ifs with h
  · rw [sq]
    conv_lhs => arg 1; rw [dim_eq_sum_below Λ]
    rw [sum_mul, sum_filter]
    refine sum_congr rfl fun μ _ => ?_
    split_ifs <;> simp
  · simp

/-- **The Plancherel probability that the first `k` rows are at most `x` does not increase with the
number of boxes**, without division: `rowSum k x (n + 1) ≤ (n + 1) · rowSum k x n`. -/
theorem rowSum_succ_le (k : ℕ) (x : ℕ → ℕ) (n : ℕ) :
    rowSum k x (n + 1) ≤ (n + 1) * rowSum k x n := by
  rw [rowSum_succ, rowSum, mul_sum, sum_filter]
  refine sum_le_sum fun μ _ => ?_
  split_ifs with h
  · calc _ ≤ numStandardYoungTableaux μ.1 *
          ∑ Λ : Level (n + 1) with Covers μ.1 Λ.1, numStandardYoungTableaux Λ.1 :=
          Nat.mul_le_mul_left _ (sum_le_sum fun Λ _ => by split_ifs <;> simp)
      _ = _ := by rw [sum_dim_above]; ring
  · refine (Nat.mul_eq_zero.mpr (Or.inr (sum_eq_zero fun Λ hΛ => ?_))).le
    exact if_neg fun hΛ' => h (hΛ'.of_covers (mem_filter.mp hΛ).2)

theorem rowSum_zero_le (k : ℕ) (x : ℕ → ℕ) : rowSum k x 0 ≤ 1 := by
  have h : ∀ μ : Level 0, μ = ⟨⊥, rfl⟩ := fun μ => Subtype.ext (by
    ext c; simp [card_eq_zero.mp μ.2])
  have hu : (univ : Finset (Level 0)) = {⟨⊥, rfl⟩} := by
    ext μ; simp [h μ]
  rw [rowSum, sum_filter, hu, sum_singleton, numStandardYoungTableaux_bot]
  split_ifs <;> simp

/-- `∑ (dim λ)² = n!`: the Plancherel measure has total mass one. -/
theorem sum_dim_sq : ∀ n : ℕ, ∑ μ : Level n, numStandardYoungTableaux μ.1 ^ 2 = n.factorial
  | 0 => by
    have h : ∀ μ : Level 0, μ = ⟨⊥, rfl⟩ := fun μ => Subtype.ext (by
      ext c; simp [card_eq_zero.mp μ.2])
    rw [Fintype.sum_eq_single ⟨⊥, rfl⟩ fun μ hμ => absurd (h μ) hμ, numStandardYoungTableaux_bot]
    rfl
  | n + 1 => by
    have h := rowSum_succ 0 (fun _ => 0) n
    simp only [rowSum, RowsLE, Nat.not_lt_zero, false_imp_iff, implies_true, filter_true,
      if_true, sum_dim_above] at h
    rw [h, Nat.factorial_succ, ← sum_dim_sq n, mul_sum]
    exact sum_congr rfl fun _ _ => by ring

end QOU.PlancherelRowBound
