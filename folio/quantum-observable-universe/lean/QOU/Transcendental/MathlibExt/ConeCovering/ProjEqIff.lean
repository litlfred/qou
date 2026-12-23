import QOU.Transcendental.MathlibExt.ConeCovering.DeckRight

/-!
# ConeCovering: `proj_eq_iff`

* `deck`: the action of `Q`.
* `proj_eq_iff`

Archimedean step: T3 `proj_eq_iff`
-/

open CategoryTheory CategoryTheory.Limits Opposite Simplicial Topology unitInterval

universe u

namespace TopCat

open SSet

variable {A P Q : Type u} [Group A] [Group P] [Group Q] {π : P →* Q} (a : A →* P)
  (h : ∀ x, π (a x) = 1)

namespace coneCover

/-- The action of `Q`. -/
noncomputable def deck : Q →* End (coneCover a h) :=
  doubleCylinder.deck ((toTop.mapEnd _).comp (copies.deck Q (nerve (SingleObj A))))
    ((toTop.mapEnd _).comp (nerveCover.deck π)) ((toTop.mapEnd _).comp (copies.deck Q Δ[0]))
    (deck_left a h) deck_right

theorem proj_eq_iff (p q : coneCover a h) : proj a h p = proj a h q ↔
    ∃ s, act (deck a h s) p = q := by
  refine doubleCylinder.map_eq_iff _ _ _ _ ?_ ?_ ?_ p q
  · exact toTop_map_eq_iff copies.proj_surjective copies.proj_eq_iff
  · exact toTop_map_eq_iff nerveCover.proj_surjective nerveCover.proj_eq_iff
  · intro x y
    refine Iff.trans ?_ (toTop_map_eq_iff copies.proj_surjective copies.proj_eq_iff x y)
    exact iff_of_true ((homeoOfIso terminalIsoPUnit).injective rfl)
      (subsingleton_toTop_point.elim _ _)

end coneCover

end TopCat
