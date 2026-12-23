/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.GenBraid.WordSlab

set_option autoImplicit false

/-!
# The word picture of a stabilised braid word

A braid word `w` on `k + 1` strands becomes a word `inclW w` on `k + 2` strands by adding a
strand at the new outermost position `Fin.last (k + 1)` that no crossing touches
(`σ_i ↦ σ_i`). This file records how the word picture of `inclW w ++ t` looks before `t`:
the old strands are where they were in the picture of `w`, and the new strand stays at its
starting level.

## What is a DEFINITION here

* `GenBraid.inclC`, `GenBraid.inclW` — a crossing or a word on one more strand.
* `GenBraid.lastC b` — the new crossing `σ_k^±` between positions `k` and `k + 1`.

## What is a THEOREM here

* `GenBraid.prefixPerm_inclW_castSucc`, `GenBraid.prefixPerm_inclW_last` — the positions.
* `GenBraid.wordPos_inclW_castSucc`, `GenBraid.wordPos_inclW_last` — the picture.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

namespace GenBraid

open QOU.BraidKnot QOU.Knot.BraidClosure GeomBraid

variable {k : ℕ}

/-- A crossing on `k + 1` strands as a crossing on `k + 2` strands. -/
def inclC (c : BraidCrossing (k + 1)) : BraidCrossing (k + 2) := ⟨Fin.castSucc c.gen, c.positive⟩

/-- A word on `k + 1` strands as a word on `k + 2` strands. -/
def inclW (w : BraidWord (k + 1)) : BraidWord (k + 2) := w.map inclC

/-- The new crossing `σ_k^±` of the stabilisation. -/
def lastC (b : Bool) : BraidCrossing (k + 2) := ⟨Fin.last k, b⟩

@[simp] lemma inclW_length (w : BraidWord (k + 1)) : (inclW w).length = w.length := by simp [inclW]

lemma inclW_get (w : BraidWord (k + 1)) {s : ℕ} (hs : s < (inclW w).length) :
    (inclW w).get ⟨s, hs⟩ = inclC (w.get ⟨s, by simpa using hs⟩) := by simp [inclW]

lemma loIdx_inclC (c : BraidCrossing (k + 1)) :
    loIdx (inclC c).gen = Fin.castSucc (loIdx c.gen) := Fin.ext rfl

lemma hiIdx_inclC (c : BraidCrossing (k + 1)) :
    hiIdx (inclC c).gen = Fin.castSucc (hiIdx c.gen) := Fin.ext rfl

lemma swap_inclC_castSucc (c : BraidCrossing (k + 1)) (q : Fin (k + 1)) :
    crossingSwap (inclC c) (Fin.castSucc q) = Fin.castSucc (crossingSwap c q) := by
  unfold crossingSwap
  rw [loIdx_inclC, hiIdx_inclC]
  exact (Fin.castSucc_injective _).swap_apply _ _ _

lemma swap_inclC_last (c : BraidCrossing (k + 1)) :
    crossingSwap (inclC c) (Fin.last (k + 1)) = Fin.last (k + 1) := by
  unfold crossingSwap
  rw [loIdx_inclC, hiIdx_inclC]
  exact Equiv.swap_apply_of_ne_of_ne (Fin.castSucc_lt_last _).ne' (Fin.castSucc_lt_last _).ne'

theorem prefixPerm_inclW_castSucc (w : BraidWord (k + 1)) (s : ℕ) (p : Fin (k + 1)) :
    prefixPerm (inclW w) s (Fin.castSucc p) = Fin.castSucc (prefixPerm w s p) := by
  induction s with
  | zero => rfl
  | succ s ih =>
    rw [prefixPerm_succ', prefixPerm_succ' w]
    by_cases hs : s < w.length
    · rw [dif_pos (by simpa using hs), dif_pos hs, Equiv.Perm.mul_apply, Equiv.Perm.mul_apply, ih,
        inclW_get, swap_inclC_castSucc]
    · rw [dif_neg (by simpa using hs), dif_neg hs, ih]

theorem prefixPerm_inclW_last (w : BraidWord (k + 1)) (s : ℕ) :
    prefixPerm (inclW w) s (Fin.last (k + 1)) = Fin.last (k + 1) := by
  induction s with
  | zero => rfl
  | succ s ih =>
    rw [prefixPerm_succ']
    by_cases hs : s < (inclW w).length
    · rw [dif_pos hs, Equiv.Perm.mul_apply, ih, inclW_get, swap_inclC_last]
    · rw [dif_neg hs, ih]

lemma lvl_castSucc (q : Fin (k + 1)) : lvl (Fin.castSucc q) = lvl q := rfl

lemma zeta_inclW_castSucc (w : BraidWord (k + 1)) (s : ℕ) (q : Fin (k + 1)) :
    zeta (inclW w) s (Fin.castSucc q) = zeta w s q := by
  unfold zeta
  by_cases hs : s < w.length
  · rw [dif_pos (by simpa using hs), dif_pos hs, inclW_get]
    simp only [loIdx_inclC, hiIdx_inclC, (Fin.castSucc_injective _).eq_iff]
    rfl
  · rw [dif_neg (by simpa using hs), dif_neg hs]

lemma zeta_inclW_last (w : BraidWord (k + 1)) (s : ℕ) :
    zeta (inclW w) s (Fin.last (k + 1)) = 0 := by
  unfold zeta
  by_cases hs : s < (inclW w).length
  · rw [dif_pos hs, inclW_get, loIdx_inclC, hiIdx_inclC,
      if_neg (Fin.castSucc_lt_last _).ne', if_neg (Fin.castSucc_lt_last _).ne']
  · rw [dif_neg hs]

lemma stripYZ_inclW_castSucc (w : BraidWord (k + 1)) (s : ℕ) (q : Fin (k + 1)) (b : ℕ) (u : ℝ) :
    stripYZ (inclW w) s (Fin.castSucc q) b u = stripYZ w s q b u := by
  unfold stripYZ
  rw [zeta_inclW_castSucc]
  by_cases hs : s < w.length
  · simp only [dif_pos (show s < (inclW w).length by simpa using hs), dif_pos hs, inclW_get,
      swap_inclC_castSucc, lvl_castSucc]
  · simp only [dif_neg (show ¬ s < (inclW w).length by simpa using hs), dif_neg hs, lvl_castSucc]

lemma stripYZ_inclW_last (w : BraidWord (k + 1)) (s : ℕ) (b : ℕ) :
    stripYZ (inclW w) s (Fin.last (k + 1)) b 0 = (-lvl (Fin.last (k + 1)), 0) := by
  unfold stripYZ
  rw [zeta_inclW_last]
  have e : (if h : s < (inclW w).length then crossingSwap ((inclW w).get ⟨s, h⟩) (Fin.last (k + 1))
      else Fin.last (k + 1)) = Fin.last (k + 1) := by
    split_ifs with hs
    · rw [inclW_get, swap_inclC_last]
    · rfl
  simp only [e]
  split_ifs <;> ext <;> simp

/-- **The old strands are where they were.** -/
theorem wordPos_inclW_castSucc (w : BraidWord (k + 1)) (p : Fin (k + 1)) (j : ℕ) :
    wordPos (inclW w) (Fin.castSucc p) j = wordPos w p j := by
  unfold wordPos
  rw [prefixPerm_inclW_castSucc, stripYZ_inclW_castSucc]

/-- **The new strand stays at its level.** -/
theorem wordPos_inclW_last (w : BraidWord (k + 1)) (j : ℕ) :
    wordPos (inclW w) (Fin.last (k + 1)) j = (-lvl (Fin.last (k + 1)), 0) := by
  unfold wordPos
  rw [prefixPerm_inclW_last, stripYZ_inclW_last]

lemma endPerm_inclW_castSucc (w : BraidWord (k + 1)) (p : Fin (k + 1)) :
    endPerm (inclW w) (Fin.castSucc p) = Fin.castSucc (endPerm w p) := by
  unfold endPerm; rw [inclW_length, prefixPerm_inclW_castSucc]

lemma endPerm_inclW_last (w : BraidWord (k + 1)) :
    endPerm (inclW w) (Fin.last (k + 1)) = Fin.last (k + 1) := prefixPerm_inclW_last _ _

end GenBraid

end QOU.MathlibExt.PL
