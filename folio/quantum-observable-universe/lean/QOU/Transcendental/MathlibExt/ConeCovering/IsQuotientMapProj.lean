import QOU.Transcendental.MathlibExt.ConeCovering.ProjEqIff

/-!
# ConeCovering: `isQuotientMap_proj`

* `isQuotientMap_proj`

Archimedean step: T3 `isQuotientMap_proj`
-/

open CategoryTheory CategoryTheory.Limits Opposite Simplicial Topology unitInterval

universe u

namespace TopCat

open SSet

variable {A P Q : Type u} [Group A] [Group P] [Group Q] {π : P →* Q} (a : A →* P)
  (h : ∀ x, π (a x) = 1)

namespace coneCover

theorem isQuotientMap_proj : IsQuotientMap (proj a h) := by
  have c := copies.isCoveringMap_proj Q (nerve (SingleObj A))
  refine doubleCylinder.isQuotientMap_map _ _ (surjective_toTop_map copies.proj_surjective)
    c.isOpenMap (isQuotientMap_toTop_map nerveCover.proj_surjective) ?_
  have : Subsingleton (⊤_ TopCat.{u} : TopCat.{u}) :=
    ⟨fun _ _ => (homeoOfIso terminalIsoPUnit).injective rfl⟩
  have : DiscreteTopology (⊤_ TopCat.{u} : TopCat.{u}) := Subsingleton.discreteTopology
  refine isQuotientMap_iff.mpr ⟨fun p => ?_, fun U => ⟨fun hU => hU.preimage
    (terminal.from (toTop.obj (copies Q Δ[0]))).hom.continuous, fun _ => isOpen_discrete U⟩⟩
  obtain ⟨x⟩ : Nonempty (toTop.obj (copies Q (Δ[0] : SSet.{u}))) :=
    ⟨vertex _ ((1 : Q), stdSimplex.const 0 0 _)⟩
  exact ⟨x, Subsingleton.elim _ _⟩

end coneCover

end TopCat
