import QOU.Transcendental.MathlibExt.ConeCovering.ExistsIsOpen

/-!
# The covering of a mapping cone of classifying spaces

Let `a : A →* P` and `π : P →* Q` be homomorphisms with `π ∘ a = 1`. The mapping cone of `BA ⟶ BP` has
a covering with group `Q`: the covering of `BP` given by `π`, with a cone on each of the copies of
`BA` that lie over `BA`.

* `TopCat.coneCover a h`: the covering space, a double mapping cylinder.
* `TopCat.coneCover.isCoveringMap_proj`: the projection is a covering map.

Archimedean step: T3 `isCoveringMap_proj`
-/

open CategoryTheory CategoryTheory.Limits Opposite Simplicial Topology unitInterval

universe u

namespace TopCat

open SSet

variable {A P Q : Type u} [Group A] [Group P] [Group Q] {π : P →* Q} (a : A →* P)
  (h : ∀ x, π (a x) = 1)

namespace coneCover

/-- **The projection to the mapping cone is a covering map.** -/
theorem isCoveringMap_proj : IsCoveringMap (proj a h) := by
  letI : MulAction Q (coneCover a h) :=
    { smul := fun s => act (deck a h s)
      one_smul := fun x => by
        change act (deck a h 1) x = x
        rw [map_one]; rfl
      mul_smul := fun s t x => by
        change act (deck a h (s * t)) x = _
        rw [map_mul]; rfl }
  haveI : ContinuousConstSMul Q (coneCover a h) :=
    ⟨fun s => (show coneCover a h ⟶ coneCover a h from (deck a h s).asHom).hom.continuous⟩
  exact IsCoveringMap.of_mulAction (G := Q) (isQuotientMap_proj a h) (proj_eq_iff a h)
    (exists_isOpen a h)

end coneCover

end TopCat
