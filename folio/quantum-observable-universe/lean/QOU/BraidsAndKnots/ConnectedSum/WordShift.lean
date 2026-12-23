/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.GenBraid.WordSlab

set_option autoImplicit false

/-!
# A braid word on a block of the strands

The word `w` on `m` strands, read on the strands `d, …, d + m - 1` of `n` strands
(`shiftWord d h w`). The strands of the block move as in `w`, shifted by `d` (`wordPos_shift`), and
the other strands run straight (`wordPos_shift_off`).

Also: after its last crossing every strand of a word runs straight (`wordPos_ge`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

namespace GeomBraid

open QOU.BraidKnot QOU.Knot.BraidClosure

variable {m n : ℕ}

/-! ## After the last crossing -/

lemma prefixPerm_ge (w : BraidWord n) {s : ℕ} (hs : w.length ≤ s) :
    prefixPerm w s = endPerm w := by
  induction s with
  | zero => rw [endPerm, Nat.le_zero.1 hs]
  | succ s ih =>
    rcases Nat.lt_or_ge s w.length with h | h
    · rw [endPerm, show w.length = s + 1 by omega]
    · rw [prefixPerm_succ', dif_neg (by omega), ih h]

/-- **After its last crossing a word is straight.** -/
lemma wordPos_ge (w : BraidWord n) (p : Fin n) {j : ℕ} (hj : 2 * w.length ≤ j) :
    wordPos w p j = (-lvl (endPerm w p), 0) := by
  have h : ¬ j / 2 < w.length := by omega
  rw [wordPos, prefixPerm_ge w (by omega)]
  simp only [stripYZ, zeta, dif_neg h]
  split_ifs <;> ext <;> simp <;> ring

/-! ## The block -/

/-- Position `q` of the block. -/
def shiftPos (d : ℕ) (h : m + d ≤ n) (q : Fin m) : Fin n := ⟨q + d, by omega⟩

/-- A crossing in the block. -/
def shiftCr (d : ℕ) (h : m + d ≤ n) (c : BraidCrossing m) : BraidCrossing n :=
  ⟨⟨c.gen + d, by have := c.gen.isLt; omega⟩, c.positive⟩

/-- **A word in the block.** -/
def shiftWord (d : ℕ) (h : m + d ≤ n) (w : BraidWord m) : BraidWord n := w.map (shiftCr d h)

variable {d : ℕ} {h : m + d ≤ n}

@[simp] lemma shiftWord_length (w : BraidWord m) : (shiftWord d h w).length = w.length := by
  simp [shiftWord]

lemma shiftWord_get (w : BraidWord m) {s : ℕ} (hs : s < w.length)
    (hs' : s < (shiftWord d h w).length) :
    (shiftWord d h w).get ⟨s, hs'⟩ = shiftCr d h (w.get ⟨s, hs⟩) := by
  simp [shiftWord]

lemma shiftPos_injective : Function.Injective (shiftPos d h) := fun a b e => by
  have := congrArg Fin.val e
  simp only [shiftPos] at this
  exact Fin.ext (by omega)

lemma loIdx_shift (c : BraidCrossing m) :
    loIdx (shiftCr d h c).gen = shiftPos d h (loIdx c.gen) := rfl

lemma hiIdx_shift (c : BraidCrossing m) :
    hiIdx (shiftCr d h c).gen = shiftPos d h (hiIdx c.gen) :=
  Fin.ext (by simp [hiIdx, shiftCr, shiftPos]; omega)

lemma crossingSwap_shift (c : BraidCrossing m) (q : Fin m) :
    crossingSwap (shiftCr d h c) (shiftPos d h q) = shiftPos d h (crossingSwap c q) := by
  rw [crossingSwap, crossingSwap, loIdx_shift, hiIdx_shift]
  exact (shiftPos_injective.map_swap _ _ _).symm

/-- A position outside the block. -/
def OffBlock (m d : ℕ) (q : Fin n) : Prop := q.val < d ∨ m + d ≤ q.val

lemma OffBlock.ne {q : Fin n} (hq : OffBlock m d q) (q' : Fin m) : q ≠ shiftPos d h q' := by
  rintro rfl
  have := q'.isLt
  rcases hq with hq | hq <;> simp only [shiftPos] at hq <;> omega

lemma crossingSwap_off (c : BraidCrossing m) {q : Fin n} (hq : OffBlock m d q) :
    crossingSwap (shiftCr d h c) q = q := by
  rw [crossingSwap, loIdx_shift, hiIdx_shift]
  exact Equiv.swap_apply_of_ne_of_ne (hq.ne _) (hq.ne _)

lemma prefixPerm_shift (w : BraidWord m) (s : ℕ) (q : Fin m) :
    prefixPerm (shiftWord d h w) s (shiftPos d h q) = shiftPos d h (prefixPerm w s q) := by
  induction s with
  | zero => rfl
  | succ s ih =>
    rw [prefixPerm_succ', prefixPerm_succ']
    by_cases hs : s < w.length
    · rw [dif_pos (by simpa using hs), dif_pos hs, Equiv.Perm.mul_apply, Equiv.Perm.mul_apply, ih,
        shiftWord_get w hs, crossingSwap_shift]
    · rw [dif_neg (by simpa using hs), dif_neg hs, ih]

lemma prefixPerm_off (w : BraidWord m) (s : ℕ) {q : Fin n} (hq : OffBlock m d q) :
    prefixPerm (shiftWord d h w) s q = q := by
  induction s with
  | zero => rfl
  | succ s ih =>
    rw [prefixPerm_succ']
    by_cases hs : s < w.length
    · rw [dif_pos (by simpa using hs), Equiv.Perm.mul_apply, ih, shiftWord_get w hs,
        crossingSwap_off _ hq]
    · rw [dif_neg (by simpa using hs), ih]

lemma endPerm_shift (w : BraidWord m) (q : Fin m) :
    endPerm (shiftWord d h w) (shiftPos d h q) = shiftPos d h (endPerm w q) := by
  rw [endPerm, shiftWord_length, prefixPerm_shift]; rfl

lemma endPerm_off (w : BraidWord m) {q : Fin n} (hq : OffBlock m d q) :
    endPerm (shiftWord d h w) q = q := prefixPerm_off w _ hq

lemma lvl_shift (q : Fin m) : lvl (shiftPos d h q) = lvl q + d := by
  simp [lvl, shiftPos]; ring

lemma zeta_shift (w : BraidWord m) (s : ℕ) (q : Fin m) :
    zeta (shiftWord d h w) s (shiftPos d h q) = zeta w s q := by
  unfold zeta
  by_cases hs : s < w.length
  · rw [dif_pos (by simpa using hs), dif_pos hs, shiftWord_get w hs]
    simp only [loIdx_shift, hiIdx_shift, shiftPos_injective.eq_iff]
    rfl
  · rw [dif_neg (by simpa using hs), dif_neg hs]

lemma zeta_off (w : BraidWord m) (s : ℕ) {q : Fin n} (hq : OffBlock m d q) :
    zeta (shiftWord d h w) s q = 0 := by
  unfold zeta
  by_cases hs : s < w.length
  · rw [dif_pos (by simpa using hs), shiftWord_get w hs, loIdx_shift, hiIdx_shift,
      if_neg (hq.ne _), if_neg (hq.ne _)]
  · rw [dif_neg (by simpa using hs)]

/-- **The strands of the block move as in the word.** -/
lemma wordPos_shift (w : BraidWord m) (p : Fin m) (j : ℕ) :
    wordPos (shiftWord d h w) (shiftPos d h p) j = ((wordPos w p j).1 - d, (wordPos w p j).2) := by
  unfold wordPos
  rw [prefixPerm_shift]
  generalize prefixPerm w (j / 2) p = q
  simp only [stripYZ, zeta_shift]
  by_cases hs : j / 2 < w.length
  · simp only [dif_pos (show j / 2 < (shiftWord d h w).length by simpa using hs), dif_pos hs,
      shiftWord_get w hs, crossingSwap_shift, lvl_shift]
    split_ifs <;> ext <;> simp <;> ring
  · simp only [dif_neg (show ¬ j / 2 < (shiftWord d h w).length by simpa using hs), dif_neg hs,
      lvl_shift]
    split_ifs <;> ext <;> simp <;> ring

/-- **The other strands run straight.** -/
lemma wordPos_shift_off (w : BraidWord m) {q : Fin n} (hq : OffBlock m d q) (j : ℕ) :
    wordPos (shiftWord d h w) q j = (-lvl q, 0) := by
  unfold wordPos
  rw [prefixPerm_off w _ hq]
  simp only [stripYZ, zeta_off w _ hq]
  by_cases hs : j / 2 < w.length
  · simp only [dif_pos (show j / 2 < (shiftWord d h w).length by simpa using hs),
      shiftWord_get w hs, crossingSwap_off _ hq]
    split_ifs <;> ext <;> simp <;> ring
  · simp only [dif_neg (show ¬ j / 2 < (shiftWord d h w).length by simpa using hs)]
    split_ifs <;> ext <;> simp <;> ring

/-- The strands of a word on `m` strands stay above `y = -m`. -/
lemma neg_le_wordPos (w : BraidWord m) (p : Fin m) (j : ℕ) : -(m : ℝ) ≤ (wordPos w p j).1 := by
  have hl : ∀ q : Fin m, lvl q ≤ m := fun q => by
    unfold lvl; exact_mod_cast q.isLt
  unfold wordPos
  generalize prefixPerm w (j / 2) p = q
  simp only [stripYZ]
  generalize (if h : j / 2 < w.length then crossingSwap (w.get ⟨j / 2, h⟩) q else q) = q'
  have h1 := hl q
  have h2 := hl q'
  split_ifs <;> simp only <;> linarith

end GeomBraid

end QOU.MathlibExt.PL
