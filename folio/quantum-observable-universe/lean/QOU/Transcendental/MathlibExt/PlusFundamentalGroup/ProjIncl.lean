import QOU.Transcendental.MathlibExt.PlusFundamentalGroup.ActDeckIncl

/-!
# PlusFundamentalGroup: `proj_incl`

* `proj_incl`

Archimedean step: T3 `proj_incl`
-/

open CategoryTheory Opposite Simplicial SSet Topology

universe u

namespace TopCat.coneCover

variable {A P Q : Type u} [Group A] [Group P] [Group Q] {π : P →* Q}
  (a : A →* P) (h : ∀ x, π (a x) = 1)

theorem proj_incl (y : toTop.obj (nerveCover π)) : proj a h (incl a h y) =
    mappingCone.incl (classifyingSpace.map a) (toTop.map (nerveCover.proj π) y) :=
  ConcreteCategory.congr_hom (doubleCylinder.incl_map _ _ _ _ _) y

end TopCat.coneCover
