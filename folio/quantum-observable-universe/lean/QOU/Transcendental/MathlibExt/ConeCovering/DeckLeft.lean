import QOU.Transcendental.MathlibExt.ConeCovering.CommLeft

/-!
# ConeCovering: `deck_left`

* `proj`: the projection to the mapping cone.
* `deck_left`

Archimedean step: T3 `deck_left`
-/

open CategoryTheory CategoryTheory.Limits Opposite Simplicial Topology unitInterval

universe u

namespace TopCat

open SSet

variable {A P Q : Type u} [Group A] [Group P] [Group Q] {π : P →* Q} (a : A →* P)
  (h : ∀ x, π (a x) = 1)

namespace coneCover

/-- The projection to the mapping cone. -/
noncomputable def proj : coneCover a h ⟶ mappingCone (classifyingSpace.map a) :=
  doubleCylinder.map (toTop.map (copies.proj Q _)) (toTop.map (nerveCover.proj π))
    (terminal.from _) (comm_left a h) (Subsingleton.elim _ _)

theorem deck_left (s : Q) : toTop.map (copies.deck Q (nerve (SingleObj A)) s).asHom ≫ left a h =
    left a h ≫ toTop.map (nerveCover.deck π s).asHom :=
  (toTop.map_comp _ _).symm.trans ((congrArg toTop.map (nerveCover.deck_lift a h s)).trans
    (toTop.map_comp _ _))

end coneCover

end TopCat
