import QOU.Transcendental.MathlibExt.ConeCoverSimplyConnected.TupleClassNull

/-!
# ConeCoverSimplyConnected: `tupleClass_eq`

* `tupleClass_eq`: the class of the edge from `1` to `d` depends only on the image of `d` in `Q`.

Archimedean step: T3 `tupleClass_eq`
-/

open CategoryTheory CategoryTheory.Limits Opposite Simplicial Topology unitInterval

universe u

namespace TopCat.coneCover

open SSet nerveCover

variable {A P Q : Type u} [Group A] [Group P] [Group Q] {π : P →* Q} (a : A →* P)
  (h : ∀ x, π (a x) = 1)

/-- The class of the edge from `1` to `d` depends only on the image of `d` in `Q`. -/
theorem tupleClass_eq (ha : π.ker = a.range) (c d e : P) {v v' : (nerveCover π) _⦋0⦌}
    (hc : π c = v.1.2 0) (hd : π d = v'.1.2 0) (he : π e = v'.1.2 0) :
    tupleClass a h c d hc hd = tupleClass a h c e hc he := by
  rw [← tupleClass_comp a h c d e hc hd he, tupleClass_null a h d e (ha ▸ by
    change π (e * d⁻¹) = 1
    rw [map_mul, map_inv, hd, he, mul_inv_cancel]) hd he, Category.comp_id]

end TopCat.coneCover
