import QOU.Transcendental.MathlibExt.TopologicalHorn.ContinuousHornDist

/-!
# TopologicalHorn: `hornDist_le`

* `hornDist_le`

Archimedean step: T3 `hornDist_le`
-/

open CategoryTheory Opposite Simplicial NNReal

universe u

namespace TopCat

open SSet

variable {n : ℕ} (k : Fin (n + 2))

theorem hornDist_le (z : simplex.{u} (n + 1)) (i : Fin (n + 1)) :
    hornDist k z ≤ z.down.1 (k.succAbove i) :=
  NNReal.coe_le_coe.mpr (Finset.inf'_le (fun i : Fin (n + 1) =>
    (⟨z.down.1 (k.succAbove i), z.down.2 _⟩ : ℝ≥0)) (Finset.mem_univ i))

end TopCat
