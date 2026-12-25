import QOU.Transcendental.MathlibExt.PlusFundamentalGroup.MapClassOf

/-!
# PlusFundamentalGroup: `classOf_surjective`

* `classOf_surjective`

Archimedean step: T3 `classOf_surjective`
-/

open CategoryTheory Opposite Simplicial SSet Topology

universe u

namespace plusSpace

open TopCat

theorem classOf_surjective {P : Type u} [Group P] : Function.Surjective (classOf (P := P)) := fun a => by
  obtain ⟨g, hg⟩ := QuotientGroup.mk_surjective (piOneEquiv P a)
  exact ⟨g, (piOneEquiv P).injective ((piOneEquiv_classOf g).trans hg)⟩

end plusSpace
