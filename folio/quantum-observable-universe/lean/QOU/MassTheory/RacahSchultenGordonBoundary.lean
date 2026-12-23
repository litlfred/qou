/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.MassTheory.RacahSchultenGordon

/-!
# The Racah sum at the ends of the admissible range

The recursion `QSchultenGordon` uses the convention that the Racah column is `0` at an edge `j`
that violates a triangle inequality.  Next to an admissible `j` this agrees with the plain sum:

* **Above the top.** If `j` is admissible but `j + 1` is not, then `j + 1 > j₂ + j₃` or
  `j + 1 > j₅ + j₆`. Then the face sum `j+1+j₅+j₆` (or `j+1+j₂+j₃`) exceeds the pair sum
  `j₂+j₃+j₅+j₆`, so the Racah window is empty and the plain sum is `0`.
* **Below the bottom.** The same argument.

Both hold over every commutative ring.
-/

namespace QOU.MassTheory.RacahSchultenGordon

open Finset

/-- Above the top of the admissible range the Racah window is empty. -/
theorem racahSumB_above {R : Type*} [CommRing R] (q : Rˣ) (j j₂ j₃ j₄ j₅ j₆ : ℕ)
    (h23 : Tri j j₂ j₃) (h56 : Tri j j₅ j₆)
    (habove : ¬ (Tri (j + 1) j₂ j₃ ∧ Tri (j + 1) j₅ j₆)) :
    racahSumB q (j + 1) j₂ j₃ j₄ j₅ j₆ = 0 := by
  unfold racahSumB
  rw [Finset.Icc_eq_empty, sum_empty]
  unfold Tri at h23 h56 habove
  simp only [lo, hi, max_le_iff, le_min_iff]
  omega

/-- The plain sum equals the `Δ = 0` column wherever the neighbour `j - 1` sits at or
below an admissible `j`. -/
theorem racahSumB_pred_eq_col {R : Type*} [CommRing R] (q : Rˣ) (j j₂ j₃ j₄ j₅ j₆ : ℕ)
    (hj : 1 ≤ j) (h23 : Tri j j₂ j₃) (h56 : Tri j j₅ j₆) :
    racahSumB q (j - 1) j₂ j₃ j₄ j₅ j₆ = racahCol q j₂ j₃ j₄ j₅ j₆ (j - 1) := by
  unfold racahCol
  split_ifs with h
  · rfl
  · unfold racahSumB
    rw [Finset.Icc_eq_empty, sum_empty]
    unfold Tri at h23 h56 h
    simp only [lo, hi, max_le_iff, le_min_iff]
    omega

/-- The plain sum at `j + 1` equals the `Δ = 0` column whenever `j` is admissible. -/
theorem racahSumB_succ_eq_col {R : Type*} [CommRing R] (q : Rˣ) (j j₂ j₃ j₄ j₅ j₆ : ℕ)
    (h23 : Tri j j₂ j₃) (h56 : Tri j j₅ j₆) :
    racahSumB q (j + 1) j₂ j₃ j₄ j₅ j₆ = racahCol q j₂ j₃ j₄ j₅ j₆ (j + 1) := by
  unfold racahCol
  split_ifs with h
  · rfl
  · exact racahSumB_above q j j₂ j₃ j₄ j₅ j₆ h23 h56 h

end QOU.MassTheory.RacahSchultenGordon
