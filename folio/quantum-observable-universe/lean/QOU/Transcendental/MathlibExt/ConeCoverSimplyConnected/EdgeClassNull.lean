import QOU.Transcendental.MathlibExt.ConeCoverSimplyConnected.TupleEqLift

/-!
# ConeCoverSimplyConnected: `edgeClass_null`

* `edgeClass_null`: the edges that come from `A` are null-homotopic.

Archimedean step: T3 `edgeClass_null`
-/

open CategoryTheory CategoryTheory.Limits Opposite Simplicial Topology unitInterval

universe u

namespace TopCat.coneCover

open SSet nerveCover

variable {A P Q : Type u} [Group A] [Group P] [Group Q] {π : P →* Q} (a : A →* P)
  (h : ∀ x, π (a x) = 1)

/-- The edges that come from `A` are null-homotopic. -/
theorem edgeClass_null {d e : P} (hde : e * d⁻¹ ∈ a.range) {v v' : (nerveCover π) _⦋0⦌}
    (k : vert (tuple π ![d, e]) 0 = v) (k' : vert (tuple π ![d, e]) 1 = v') :
    ∃ H, edgeClass (incl a h).hom (tuple π ![d, e]) 0 1 k k' = eqToHom H := by
  obtain ⟨x, hx⟩ := hde
  revert k k'
  rw [tuple_eq_lift a h hx]
  exact edgeClass_lift_null a h _ _ _ rfl

end TopCat.coneCover
