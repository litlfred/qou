import QOU.Transcendental.MathlibExt.TopologicalHorn.PushDeltaSelf

/-!
# TopologicalHorn: `push_δ_succAbove`

* `push_δ_succAbove`

Archimedean step: T3 `push_δ_succAbove`
-/

open CategoryTheory Opposite Simplicial NNReal

universe u

namespace TopCat

open SSet

variable {n : ℕ} (k : Fin (n + 2))

theorem push_δ_succAbove (i : Fin (n + 2)) (t : simplex.{u} n) (j : Fin (n + 1)) :
    (push (SimplexCategory.δ i) t).down.1 (i.succAbove j) = t.down.1 j :=
  push_mono_apply (SimplexCategory.δ i) (Fin.succAbove_right_injective (p := i)) t j

end TopCat
