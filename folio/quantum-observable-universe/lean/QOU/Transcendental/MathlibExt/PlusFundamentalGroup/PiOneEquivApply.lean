import QOU.Transcendental.MathlibExt.PlusFundamentalGroup.ProjLiftPath

/-!
# PlusFundamentalGroup: `piOneEquiv_apply`

* `piOneEquiv`: **The fundamental group of the mapping cone**, if the covering is simply
  connected.
* `piOneEquiv_apply`

Archimedean step: T3 `piOneEquiv_apply`
-/

open CategoryTheory Opposite Simplicial SSet Topology

universe u

namespace TopCat.coneCover

variable {A P Q : Type u} [Group A] [Group P] [Group Q] {π : P →* Q}
  (a : A →* P) (h : ∀ x, π (a x) = 1)

/-- **The fundamental group of the mapping cone**, if the covering is simply connected. -/
noncomputable def piOneEquiv [SimplyConnectedSpace (coneCover a h)] :
    Q ≃* KanPi (singVertex (proj a h (basePt a h))) 0 :=
  letI := deckAction a h
  haveI : ContinuousConstSMul Q (coneCover a h) :=
    ⟨fun s => (show coneCover a h ⟶ coneCover a h from (deck a h s).asHom).hom.continuous⟩
  deckEquiv (p := proj a h) (proj_eq_iff a h) (basePt a h) (isCoveringMap_proj a h) fun s x hs => by
    obtain ⟨U, -, hx, H⟩ := exists_isOpen a h x
    by_contra hne
    exact H s hne x hx ((congrArg (· ∈ U) hs).mpr hx)

theorem piOneEquiv_apply [SimplyConnectedSpace (coneCover a h)] (g : P) :
    letI := deckAction a h
    piOneEquiv a h (π g) =
      KanPi.mk (arc (orbitLoop (proj a h) (proj_eq_iff a h) (basePt a h) (liftPath a h g))) :=
  letI := deckAction a h
  orbitClass_eq (proj a h) (proj_eq_iff a h) (basePt a h) (liftPath a h g)

end TopCat.coneCover
