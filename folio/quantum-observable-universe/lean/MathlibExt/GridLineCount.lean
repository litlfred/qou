import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Finset.Max
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Data.Fintype.Prod
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# A line meets at most `3 N` squares of a grid

The square `[0, N]²` is divided into `N²` closed unit squares. A line meets at most `3 N` of them.
In each column, or in each row, it meets at most three.

The coordinates are in any commutative ring with a linear order that agrees with the operations.
-/

set_option autoImplicit false

namespace MathlibExt.GridLineCount

open Finset

/-- A set of natural numbers in which any two differ by less than three has at most three
elements. -/
theorem card_le_three (T : Finset ℕ) (h : ∀ i ∈ T, ∀ j ∈ T, j < i + 3) : T.card ≤ 3 := by
  rcases T.eq_empty_or_nonempty with rfl | hT
  · simp
  · have hs : T ⊆ Ico (T.min' hT) (T.min' hT + 3) := fun j hj =>
      mem_Ico.2 ⟨T.min'_le j hj, h _ (T.min'_mem hT) j hj⟩
    simpa using card_le_card hs

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- If the line `a X + b Y = c` with `|a| ≤ |b|` and `b ≠ 0` meets the squares `(i, j)` and
`(i, j')` of one column, then `j' < j + 3`. -/
theorem lt_add_three {a b c : R} (hab : |a| ≤ |b|) (hb : b ≠ 0) {i j j' : ℕ} {X Y X' Y' : R}
    (hX : (i : R) ≤ X ∧ X ≤ i + 1) (hY : (j : R) ≤ Y ∧ Y ≤ j + 1) (h : a * X + b * Y = c)
    (hX' : (i : R) ≤ X' ∧ X' ≤ i + 1) (hY' : (j' : R) ≤ Y' ∧ Y' ≤ j' + 1)
    (h' : a * X' + b * Y' = c) : j' < j + 3 := by
  by_contra hlt
  have h1 : ((j + 3 : ℕ) : R) ≤ j' := Nat.cast_le.2 (not_lt.1 hlt)
  push_cast at h1
  have h2 : (2 : R) ≤ Y' - Y := by linarith [hY.2, hY'.1]
  have h3 : |X - X'| ≤ 1 := abs_le.2 ⟨by linarith [hX.1, hX'.2], by linarith [hX.2, hX'.1]⟩
  have h4 : b * (Y' - Y) = a * (X - X') := by linear_combination h' - h
  have h5 : |b| * |Y' - Y| = |a| * |X - X'| := by rw [← abs_mul, h4, abs_mul]
  have h6 : (0 : R) < |b| := abs_pos.2 hb
  have h7 : |b| * 2 ≤ |b| * |Y' - Y| :=
    mul_le_mul_of_nonneg_left (h2.trans (le_abs_self _)) h6.le
  have h8 : |a| * |X - X'| ≤ |b| * 1 := mul_le_mul hab h3 (abs_nonneg _) h6.le
  linarith

/-- The case `|a| ≤ |b|` of `card_le`. -/
theorem card_le_of_abs_le {N : ℕ} {a b c : R} (hab : |a| ≤ |b|) (hb : b ≠ 0)
    (s : Finset (Fin N × Fin N)) (hs : ∀ p ∈ s, ∃ X Y : R, ((p.1 : ℕ) : R) ≤ X ∧
      X ≤ (p.1 : ℕ) + 1 ∧ ((p.2 : ℕ) : R) ≤ Y ∧ Y ≤ (p.2 : ℕ) + 1 ∧ a * X + b * Y = c) :
    s.card ≤ 3 * N := by
  refine (card_le_mul_card_image (f := Prod.fst) s 3 fun i _ => ?_).trans
    (Nat.mul_le_mul_left 3 ((card_le_univ _).trans (Fintype.card_fin N).le))
  rw [← card_image_of_injOn (f := fun p : Fin N × Fin N => (p.2 : ℕ))]
  · refine card_le_three _ fun j hj j' hj' => ?_
    obtain ⟨p, hp, rfl⟩ := mem_image.1 hj
    obtain ⟨p', hp', rfl⟩ := mem_image.1 hj'
    obtain ⟨hps, rfl⟩ := mem_filter.1 hp
    obtain ⟨hps', he⟩ := mem_filter.1 hp'
    obtain ⟨X, Y, h1, h2, h3, h4, h5⟩ := hs p hps
    obtain ⟨X', Y', h1', h2', h3', h4', h5'⟩ := hs p' hps'
    rw [he] at h1' h2'
    exact lt_add_three hab hb ⟨h1, h2⟩ ⟨h3, h4⟩ h5 ⟨h1', h2'⟩ ⟨h3', h4'⟩ h5'
  · intro p hp p' hp' he
    exact Prod.ext ((mem_filter.1 hp).2.trans (mem_filter.1 hp').2.symm) (Fin.ext he)

/-- **A line meets at most `3 N` closed squares of the grid.** Let `a X + b Y = c` be the equation
of a line. If every square `[i, i + 1] × [j, j + 1]` with `(i, j) ∈ s` has a point of the line, then
`s` has at most `3 N` elements. -/
theorem card_le {N : ℕ} {a b c : R} (h : a ≠ 0 ∨ b ≠ 0)
    (s : Finset (Fin N × Fin N)) (hs : ∀ p ∈ s, ∃ X Y : R, ((p.1 : ℕ) : R) ≤ X ∧
      X ≤ (p.1 : ℕ) + 1 ∧ ((p.2 : ℕ) : R) ≤ Y ∧ Y ≤ (p.2 : ℕ) + 1 ∧ a * X + b * Y = c) :
    s.card ≤ 3 * N := by
  rcases le_total |a| |b| with hab | hab
  · refine card_le_of_abs_le hab (fun hb => ?_) s hs
    rw [hb, abs_zero, abs_nonpos_iff] at hab
    exact h.elim (fun h => h hab) fun h => h hb
  · rw [← card_image_of_injective s Prod.swap_injective]
    refine card_le_of_abs_le (a := b) (b := a) (c := c) hab (fun ha => ?_) _ fun x hx => ?_
    · rw [ha, abs_zero, abs_nonpos_iff] at hab
      exact h.elim (fun h => h ha) fun h => h hab
    · obtain ⟨p, hp, rfl⟩ := mem_image.1 hx
      obtain ⟨X, Y, h1, h2, h3, h4, h5⟩ := hs p hp
      exact ⟨Y, X, h3, h4, h1, h2, by rw [add_comm]; exact h5⟩

end MathlibExt.GridLineCount
