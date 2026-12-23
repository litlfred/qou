import QOU.Transcendental.MathlibExt.ConeCoverSimplyConnected.TupleClassComp

/-!
# ConeCoverSimplyConnected: `tupleClass_null`

* `tupleClass_null`

Archimedean step: T3 `tupleClass_null`
-/

open CategoryTheory CategoryTheory.Limits Opposite Simplicial Topology unitInterval

universe u

namespace TopCat.coneCover

open SSet nerveCover

variable {A P Q : Type u} [Group A] [Group P] [Group Q] {π : P →* Q} (a : A →* P)
  (h : ∀ x, π (a x) = 1)

theorem tupleClass_null (d e : P) (hde : e * d⁻¹ ∈ a.range) {v : (nerveCover π) _⦋0⦌}
    (hd : π d = v.1.2 0) (he : π e = v.1.2 0) : tupleClass a h d e hd he = 𝟙 _ := by
  obtain ⟨H, null⟩ := edgeClass_null a h hde (vert_tuple_zero hd) (vert_tuple_one he)
  exact null.trans (eqToHom_refl _ _)

end TopCat.coneCover
