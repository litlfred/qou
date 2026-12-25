import QOU.MathlibExt.TopologicalHorn.DeltaToOrderHom

/-!
# TopologicalHorn: `push_δ_self`

* `push_δ_self`

Archimedean step: T3 `push_δ_self`
-/

open CategoryTheory Opposite Simplicial NNReal

universe u

namespace TopCat

open SSet

variable {n : ℕ} (k : Fin (n + 2))

theorem push_δ_self (i : Fin (n + 2)) (t : simplex.{u} n) :
    (push (SimplexCategory.δ i) t).down.1 i = 0 := by
  by_contra h
  obtain ⟨j, hj, -⟩ := (push_ne_zero_iff _ t i).mp h
  exact Fin.succAbove_ne i j hj

end TopCat
