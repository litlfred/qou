import QOU.Transcendental.MathlibExt.IndiscreteSeparation.SumCoords

/-!
# IndiscreteSeparation: `continuous_coords`

* `continuous_coords`

Archimedean step: T3 `continuous_coords`
-/

open CategoryTheory Opposite Simplicial

universe u

namespace SSet

open TopCat

variable {K : SSet.{u}} {n m : ℕ}

variable {D : Type u}

theorem continuous_coords (i : Fin (n + 1)) : Continuous fun t : simplex.{u} n => coords t i :=
  continuous_simplex_iff.mp continuous_id i

end SSet
