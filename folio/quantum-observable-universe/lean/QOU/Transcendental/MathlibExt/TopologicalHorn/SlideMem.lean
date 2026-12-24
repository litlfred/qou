import QOU.Transcendental.MathlibExt.TopologicalHorn.SlideZero

/-!
# TopologicalHorn: `slide_mem`

* `slide_mem`: the end of the motion lies in the horn.

Archimedean step: T3 `slide_mem`
-/

open CategoryTheory Opposite Simplicial NNReal

universe u

namespace TopCat

open SSet

variable {n : ℕ} (k : Fin (n + 2))

/-- The end of the motion lies in the horn. -/
theorem slide_mem (z : simplex.{u} (n + 1)) {u : ℝ≥0} (h : hornDist k z ≤ u) :
    ∃ i, i ≠ k ∧ (slide k z u).down.1 i = 0 := by
  obtain ⟨i, hi⟩ := exists_hornDist k z
  exact ⟨k.succAbove i, Fin.succAbove_ne k i, by rw [slide_succAbove, min_eq_right h, hi, tsub_self]⟩

end TopCat
