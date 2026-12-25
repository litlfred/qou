import QOU.Transcendental.MathlibExt.SingularKan.OfSingMkSing

/-!
# SingularKan: `sing_ext`

* `sing_ext`

Archimedean step: T3 `sing_ext`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval NNReal

universe u

namespace TopCat

open SSet

variable {n : ℕ}

theorem sing_ext {Y : TopCat.{u}} {s s' : (toSSet.obj Y) _⦋n⦌} (h : ∀ t, ofSing s t = ofSing s' t) :
    s = s' := ULift.ext _ _ (TopCat.hom_ext (ContinuousMap.ext h))

end TopCat
