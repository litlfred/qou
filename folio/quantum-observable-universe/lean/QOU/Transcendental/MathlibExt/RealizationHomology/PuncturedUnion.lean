import QOU.Transcendental.MathlibExt.RealizationHomology.IsOpenOpenCell

/-!
# RealizationHomology: `punctured_union`

* `punctured_union`

Archimedean step: T3 `punctured_union`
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
theorem punctured_union : punctured y ∪ openCell f = Set.univ := by
  refine Set.eq_univ_of_forall fun x => ?_
  by_cases hx : x = pointOf y (bary m)
  · exact Or.inr fun ⟨a, ha⟩ => h.map_mem_punctured a (ha.trans hx)
  · exact Or.inl hx

end IsAttach

end SSet
