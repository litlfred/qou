import QOU.Transcendental.MathlibExt.IndiscreteSeparation.CoordsNonneg

/-!
# IndiscreteSeparation: `sum_coords`

* `sum_coords`

Archimedean step: T3 `sum_coords`
-/

open CategoryTheory Opposite Simplicial

universe u

namespace SSet

open TopCat

variable {K : SSet.{u}} {n m : ℕ}

variable {D : Type u}

theorem sum_coords (t : simplex.{u} n) : ∑ i, coords t i = 1 :=
  TopCat.sum_coords t

end SSet
