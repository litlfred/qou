import QOU.Transcendental.MathlibExt.ConeCoverSimplyConnected.VertTupleOne

/-!
# ConeCoverSimplyConnected: `tupleClass_comp`

* `tupleClass`: the class of the edge with given elements of `P` at its ends.
* `tupleClass_comp`

Archimedean step: T3 `tupleClass_comp`
-/

open CategoryTheory CategoryTheory.Limits Opposite Simplicial Topology unitInterval

universe u

namespace TopCat.coneCover

open SSet nerveCover

variable {A P Q : Type u} [Group A] [Group P] [Group Q] {π : P →* Q} (a : A →* P)
  (h : ∀ x, π (a x) = 1)

/-- The class of the edge with given elements of `P` at its ends. -/
noncomputable def tupleClass (d e : P) {v v' : (nerveCover π) _⦋0⦌} (hd : π d = v.1.2 0)
    (he : π e = v'.1.2 0) : (⟨incl a h (vertexPoint v)⟩ : FundamentalGroupoid (coneCover a h)) ⟶
      ⟨incl a h (vertexPoint v')⟩ :=
  edgeClass (incl a h).hom (tuple π ![d, e]) 0 1 (vert_tuple_zero hd) (vert_tuple_one he)

theorem tupleClass_comp (c d e : P) {v v' v'' : (nerveCover π) _⦋0⦌} (hc : π c = v.1.2 0)
    (hd : π d = v'.1.2 0) (he : π e = v''.1.2 0) :
    tupleClass a h c d hc hd ≫ tupleClass a h d e hd he = tupleClass a h c e hc he := by
  have t₀ : vert (tuple π ![c, d, e]) 0 = v := vertex_ext hc
  have t₁ : vert (tuple π ![c, d, e]) 1 = v' := vertex_ext hd
  have t₂ : vert (tuple π ![c, d, e]) 2 = v'' := vertex_ext he
  have e₀ := edgeClass_tuple (incl a h).hom ![c, d, e] (i := 0) (j := 1) (by decide)
    (d := c) (e := d) rfl rfl t₀ t₁ (vert_tuple_zero hc) (vert_tuple_one hd)
  have e₁ := edgeClass_tuple (incl a h).hom ![c, d, e] (i := 1) (j := 2) (by decide)
    (d := d) (e := e) rfl rfl t₁ t₂ (vert_tuple_zero hd) (vert_tuple_one he)
  have e₂ := edgeClass_tuple (incl a h).hom ![c, d, e] (i := 0) (j := 2) (by decide)
    (d := c) (e := e) rfl rfl t₀ t₂ (vert_tuple_zero hc) (vert_tuple_one he)
  rw [tupleClass, tupleClass, tupleClass, ← e₀, ← e₁, ← e₂]
  exact edgeClass_comp (incl a h).hom _ 0 1 2 t₀ t₁ t₂

end TopCat.coneCover
