import QOU.Transcendental.MathlibExt.SingularKan.OfSingDelta

/-!
# SingularKan: `ofSing_map`

* `ofSing_map`

Archimedean step: T3 `ofSing_map`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval NNReal

universe u

namespace TopCat

open SSet

variable {n : ℕ}

theorem ofSing_map {Y Z : TopCat.{u}} (f : Y ⟶ Z) (s : (toSSet.obj Y) _⦋n⦌) (t : simplex.{u} n) :
    ofSing ((toSSet.map f).app _ s) t = f (ofSing s t) := rfl

end TopCat
