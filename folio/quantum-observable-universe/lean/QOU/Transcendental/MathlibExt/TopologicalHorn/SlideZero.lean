import QOU.Transcendental.MathlibExt.TopologicalHorn.SlideOfMin

/-!
# TopologicalHorn: `slide_zero`

* `slide_zero`

Archimedean step: T3 `slide_zero`
-/

open CategoryTheory Opposite Simplicial NNReal

universe u

namespace TopCat

open SSet

variable {n : ℕ} (k : Fin (n + 2))

theorem slide_zero (z : simplex.{u} (n + 1)) : slide k z 0 = z := slide_of_min k (min_eq_left bot_le)

end TopCat
