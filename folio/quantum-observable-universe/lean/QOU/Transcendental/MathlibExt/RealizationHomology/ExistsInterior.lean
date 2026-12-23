import QOU.Transcendental.MathlibExt.RealizationHomology.PuncturedUnion

/-!
# RealizationHomology: `exists_interior`

* `exists_interior`

Archimedean step: T3 `exists_interior`
-/

open CategoryTheory Opposite Simplicial Topology ChainComplex

universe u

namespace SSet

open TopCat

variable {k : Type u} [Ring k] {F' K' F K : SSet.{u}} {m : ℕ}

namespace IsAttach

variable {f' : F' ⟶ K'} {y' : K' _⦋m⦌} {f : F ⟶ K} {y : K _⦋m⦌} (h' : IsAttach f' y')
  (h : IsAttach f y) (p : F' ⟶ F) (q : K' ⟶ K) (w : f' ≫ q = p ≫ f) (hq : q.app _ y' = y)

include h in
theorem exists_interior {x : toTop.obj K} (hx : x ∈ openCell f) :
    ∃ t, Interior t ∧ pointOf y t = x := (h.exists_point x).resolve_left hx

end IsAttach

end SSet
