import QOU.Transcendental.MathlibExt.PlusFundamentalGroup.LiftEdgeOne

/-!
# PlusFundamentalGroup: `act_deck_incl`

* `act_deck_incl`

Archimedean step: T3 `act_deck_incl`
-/

open CategoryTheory Opposite Simplicial SSet Topology

universe u

namespace TopCat.coneCover

variable {A P Q : Type u} [Group A] [Group P] [Group Q] {π : P →* Q}
  (a : A →* P) (h : ∀ x, π (a x) = 1)

theorem act_deck_incl (s : Q) (y : toTop.obj (nerveCover π)) :
    act (deck a h s) (incl a h y) = incl a h (toTop.map (nerveCover.deck π s).asHom y) :=
  doubleCylinder.map_incl_apply _ _ _ (deck_left a h s) (deck_right s) y

end TopCat.coneCover
