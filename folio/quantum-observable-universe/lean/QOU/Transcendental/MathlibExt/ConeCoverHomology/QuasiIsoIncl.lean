import MathlibExt.CopiesChains
import QOU.Transcendental.MathlibExt.ConeCoverSimplyConnected

/-!
# ConeCoverHomology: `quasiIso_incl`

* `quasiIso_incl`: the inclusion of the covering of `BP` is an isomorphism on homology if `A` is
  acyclic.

Archimedean step: T3 `quasiIso_incl`
-/

open CategoryTheory CategoryTheory.Limits Opposite Simplicial Topology ChainComplex

universe u

namespace TopCat.coneCover

open SSet

variable {k : Type u} [CommRing k] {A P Q : Type u} [Group A] [Group P] [Group Q] {π : P →* Q}
  (a : A →* P) (h : ∀ x, π (a x) = 1)

/-- The inclusion of the covering of `BP` is an isomorphism on homology if `A` is acyclic. -/
theorem quasiIso_incl (hA : Group.IsAcyclic A) : QuasiIso ((TopCat.chains k).map (incl a h)) :=
  doubleCylinder.quasiIso_incl _ _ k
    (quasiIso_toTop _ (copies.quasiIso_map Q _ (classifyingSpace.quasiIso_toPoint hA)))

end TopCat.coneCover
