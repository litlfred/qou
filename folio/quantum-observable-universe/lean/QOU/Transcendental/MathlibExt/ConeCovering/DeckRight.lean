import QOU.Transcendental.MathlibExt.ConeCovering.DeckLeft

/-!
# ConeCovering: `deck_right`

* `deck_right`

Archimedean step: T3 `deck_right`
-/

open CategoryTheory CategoryTheory.Limits Opposite Simplicial Topology unitInterval

universe u

namespace TopCat

open SSet

variable {A P Q : Type u} [Group A] [Group P] [Group Q] {π : P →* Q} (a : A →* P)
  (h : ∀ x, π (a x) = 1)

namespace coneCover

theorem deck_right (s : Q) : toTop.map (copies.deck Q (nerve (SingleObj A)) s).asHom ≫ right Q A =
    right Q A ≫ toTop.map (copies.deck Q Δ[0] s).asHom :=
  (toTop.map_comp _ _).symm.trans ((congrArg toTop.map (copies.deck_map s _)).trans
    (toTop.map_comp _ _))

end coneCover

end TopCat
