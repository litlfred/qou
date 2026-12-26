import QOU.MathlibExt.ConeCovering.SubsingletonToTopPoint

/-!
# ConeCovering: `nerveCover.isCoveringMap_proj`

* `nerveCover.isCoveringMap_proj`: the covering of the realization of the nerve.

Archimedean step: T3 `nerveCover.isCoveringMap_proj`
-/

open CategoryTheory CategoryTheory.Limits Opposite Simplicial Topology unitInterval

universe u

namespace SSet

variable {P Q : Type u} [Group P] [Group Q]

/-- The covering of the realization of the nerve. -/
theorem nerveCover.isCoveringMap_proj (π : P →* Q) : IsCoveringMap (toTop.map (nerveCover.proj π)) :=
  isCoveringMap_toTop nerveCover.proj_surjective nerveCover.proj_eq_iff (nerveCover.label π)
    (fun g d => d * g⁻¹) (fun _ hg _ h => hg (inv_eq_one.mp (mul_eq_left.mp h)))
    nerveCover.deck_label

end SSet
