import QOU.Transcendental.MathlibExt.TopologicalHorn.HornDistLe

/-!
# TopologicalHorn: `exists_hornDist`

* `exists_hornDist`

Archimedean step: T3 `exists_hornDist`
-/

open CategoryTheory Opposite Simplicial NNReal

universe u

namespace TopCat

open SSet

variable {n : ℕ} (k : Fin (n + 2))

theorem exists_hornDist (z : simplex.{u} (n + 1)) :
    ∃ i, hornDist k z = z.down.1 (k.succAbove i) := by
  obtain ⟨i, -, h⟩ := Finset.exists_mem_eq_inf' Finset.univ_nonempty
    fun i : Fin (n + 1) => (⟨z.down.1 (k.succAbove i), z.down.2 _⟩ : ℝ≥0)
  exact ⟨i, congrArg NNReal.toReal h⟩

end TopCat
