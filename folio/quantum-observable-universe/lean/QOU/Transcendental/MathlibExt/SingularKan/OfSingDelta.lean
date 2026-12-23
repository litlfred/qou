import QOU.Transcendental.MathlibExt.SingularKan.SingExt

/-!
# SingularKan: `ofSing_δ`

* `ofSing_δ`

Archimedean step: T3 `ofSing_δ`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval NNReal

universe u

namespace TopCat

open SSet

variable {n : ℕ}

theorem ofSing_δ {Y : TopCat.{u}} (s : (toSSet.obj Y) _⦋n + 1⦌) (i : Fin (n + 2)) (t : simplex.{u} n) :
    ofSing ((toSSet.obj Y).δ i s) t = ofSing s (push (SimplexCategory.δ i) t) := rfl

end TopCat
