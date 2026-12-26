import QOU.Transcendental.MathlibExt.TopologicalHorn.SlideMem

/-!
# TopologicalHorn: `δ_toOrderHom`

* `δ_toOrderHom`
-/

open CategoryTheory Opposite Simplicial NNReal

universe u

namespace TopCat

open SSet

variable {n : ℕ} (k : Fin (n + 2))

/-! ### Faces -/

theorem δ_toOrderHom (i : Fin (n + 2)) (j : Fin (n + 1)) :
    (SimplexCategory.δ i).toOrderHom j = i.succAbove j := rfl

end TopCat
