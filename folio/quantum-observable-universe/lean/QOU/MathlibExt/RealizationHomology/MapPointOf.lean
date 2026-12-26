import QOU.Transcendental.MathlibExt.RealizationHomology.ExistsInterior

/-!
# RealizationHomology: `map_pointOf`

* `map_pointOf`
* `mapsTo_openCell`
-/

open CategoryTheory Opposite Simplicial Topology ChainComplex

universe u

namespace SSet

open TopCat

variable {k : Type u} [Ring k] {F' K' F K : SSet.{u}} {m : ℕ}

namespace IsAttach

variable {f' : F' ⟶ K'} {y' : K' _⦋m⦌} {f : F ⟶ K} {y : K _⦋m⦌} (h' : IsAttach f' y')
  (h : IsAttach f y) (p : F' ⟶ F) (q : K' ⟶ K) (w : f' ≫ q = p ≫ f) (hq : q.app _ y' = y)

include hq in
theorem map_pointOf (t : simplex.{u} m) : toTop.map q (pointOf y' t) = pointOf y t := by
  rw [toTop_map_pointOf, hq]

include h' h hq in
theorem mapsTo_openCell (x : toTop.obj K') (hx : x ∈ openCell f') :
    toTop.map q x ∈ openCell f := by
  obtain ⟨t, ht, rfl⟩ := h'.exists_interior hx
  rw [map_pointOf q hq]
  exact fun e => (h.mem_range_iff t).mp e ht

end IsAttach

end SSet
