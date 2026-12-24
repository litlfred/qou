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

theorem sum_coords (t : simplex.{u} n) : ∑ i, coords t i = 1 := by
  have h : ∑ i : Fin (n + 1), t.down.1 i = 1 := t.down.2
  have := congrArg NNReal.toReal h
  rwa [NNReal.coe_sum] at this

end SSet
