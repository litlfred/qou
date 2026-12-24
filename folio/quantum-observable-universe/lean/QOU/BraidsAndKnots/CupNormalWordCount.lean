import Mathlib.Tactic
import QOU.BraidsAndKnots.VacuumRingCupHilbert

/-!
# Normal words of the one-relation cup algebra: the Hilbert identity at every rank

Order the generators so that the cup relation `Σ E_ij x_i x_j` has leading word `x_a x_b` with
`a ≠ b` and unit leading coefficient. A single quadratic rule `x_a x_b ↦ (lower)` has no overlap with
itself when `a ≠ b` (an overlap needs `b = a`), so the triple-overlap condition of the corpus diamond
lemma (`QOU.GrobnerShirshov.QuadraticPBW.compositionsTrivial_iff`, `normalFormBasis`) is vacuous and
the words with no factor `a b` are a basis of the vacuum ring.

This file counts those words. `ext k x` is the number of normal words of length `k + 1` that begin
with the letter `x`. It satisfies the transfer recursion `ext (k+1) x = Σ_y [¬(x = a ∧ y = b)] ext k y`.
The total `cnt k` (normal words of length `k`) obeys

  `cnt (k + 2) = n · cnt (k + 1) − cnt k`,  `cnt 0 = 1`, `cnt 1 = n`

(`cnt_cupHilbert`): the Hilbert series is `1/(1 − n t + t²)`, which is the named hypothesis
`VacuumRingCupHilbert.CupHilbert`. Over `ℤ`, every `n`, no field.
-/

namespace QOU.BraidsAndKnots.CupNormalWordCount

open Finset QOU.BraidsAndKnots.VacuumRingCupHilbert

variable {n : ℕ} (a b : Fin n)

/-- Normal words of length `k + 1` beginning with `x` (transfer recursion, reading from the front). -/
def ext : ℕ → Fin n → ℤ
  | 0, _ => 1
  | k + 1, x => ∑ y : Fin n, if x = a ∧ y = b then 0 else ext k y

/-- Normal words of length `k`. -/
def cnt : ℕ → ℤ
  | 0 => 1
  | k + 1 => ∑ x : Fin n, ext a b k x

/-- A word starting with `b` never begins with the forbidden factor (since `b ≠ a`), so it extends
any normal word: `ext (k+1) b = cnt (k+1)`. -/
theorem ext_succ_b (hab : a ≠ b) (k : ℕ) : ext a b (k + 1) b = cnt a b (k + 1) := by
  simp only [ext, cnt]
  refine sum_congr rfl (fun y _ => ?_)
  rw [if_neg (fun h => hab h.1.symm)]

/-- Summing the transfer recursion: one forbidden step `a → b` per word. -/
theorem cnt_step (k : ℕ) :
    cnt a b (k + 2) = (n : ℤ) * cnt a b (k + 1) - ext a b k b := by
  simp only [cnt, ext]
  have : ∀ x : Fin n, (∑ y : Fin n, if x = a ∧ y = b then (0 : ℤ) else ext a b k y)
      = (∑ y, ext a b k y) - if x = a then ext a b k b else 0 := by
    intro x
    by_cases hx : x = a
    · subst hx
      simp only [true_and, if_true]
      rw [← Finset.sum_erase_add _ _ (Finset.mem_univ b), if_pos rfl]
      rw [Finset.sum_congr rfl (fun y hy => if_neg (Finset.ne_of_mem_erase hy))]
      rw [← Finset.sum_erase_add _ _ (Finset.mem_univ b)]
      ring
    · simp [hx]
  rw [Finset.sum_congr rfl (fun x _ => this x), Finset.sum_sub_distrib]
  simp [Finset.sum_ite_eq', Finset.card_univ, Fintype.card_fin]

/-- **The Hilbert identity**: the normal-word counts satisfy the cup recursion, at every `n`. -/
theorem cnt_cupHilbert (hab : a ≠ b) : CupHilbert (n : ℤ) (cnt a b) where
  zero := rfl
  one := by simp [cnt, ext]
  step k := by
    rw [cnt_step]
    cases k with
    | zero => simp [ext, cnt]
    | succ k => rw [ext_succ_b a b hab]

end QOU.BraidsAndKnots.CupNormalWordCount
