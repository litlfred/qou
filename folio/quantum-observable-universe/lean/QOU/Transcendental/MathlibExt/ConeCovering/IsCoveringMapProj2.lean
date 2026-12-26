import QOU.Transcendental.MathlibExt.ConeCovering.IsCoveringMapProj

/-!
# ConeCovering: `copies.isCoveringMap_proj`

* `copies.isCoveringMap_proj`: the trivial covering.

Archimedean step: T3 `copies.isCoveringMap_proj`
-/

open CategoryTheory CategoryTheory.Limits Opposite Simplicial Topology unitInterval

universe u

namespace SSet

variable {P Q : Type u} [Group P] [Group Q]

/-- The trivial covering. -/
theorem copies.isCoveringMap_proj (Q : Type u) [Group Q] (K : SSet.{u}) :
    IsCoveringMap (toTop.map (copies.proj Q K)) :=
  isCoveringMap_toTop copies.proj_surjective copies.proj_eq_iff (copies.label Q K)
    (fun g d => d * g⁻¹) (fun _ hg _ h => hg (inv_eq_one.mp (mul_eq_left.mp h)))
    copies.deck_label

end SSet
