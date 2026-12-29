import BraidKnotOctonion.QPlancherelDefectSums

/-!
# Letter counts of a random word

For a word `w`, the row `λᵢ` of the insertion shape differs from the number of letters `i` by at most
the defect of `w` (`abs_rowLen_sub_count_le_defect`).
-/

set_option autoImplicit false

open Finset QOU.Mathlib Schensted

namespace QOU.QPlancherelProcess

variable {A : Type*} [CommRing A] [LinearOrder A] [IsStrictOrderedRing A]

theorem count_letters {n m : ℕ} (w : Fin n → Fin m) (i : ℕ) :
    (letters w).count i = ∑ j, if (w j : ℕ) = i then 1 else 0 := by
  rw [← sum_map_letters w fun a => if a = i then 1 else 0]
  induction letters w with
  | nil => rfl
  | cons a l ih => rw [List.count_cons, List.map_cons, List.sum_cons, ih, add_comm]; simp

/-- A row differs from a letter count by at most the defect. -/
theorem abs_rowLen_sub_count_le_defect {n m : ℕ} (w : Fin n → Fin m) (i : ℕ) :
    |((wordShape w).1.rowLen i : A) - (letters w).count i| ≤ defect A w := by
  have h := abs_rowLen_sub_count_le (letters w) i
  rw [defect, wordShape]
  generalize (letters w).sum = S at h ⊢
  exact_mod_cast h

end QOU.QPlancherelProcess
