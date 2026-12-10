import Mathlib.Algebra.Category.ModuleCat.Monoidal.Basic
import QOU.PreTranscription.T0ClosedDiagramGauge

/-!
# Closed diagrams under two transcriptions

`transcription_closed_readout`: the pre-transcription statement
`QOU.PreTranscription.T0ClosedDiagramGauge.closed_diagram_gauge_invariance` specialised to
strong monoidal transcription functors `τ₁ τ₂ : C ⥤ ModuleCat R` over a commutative ring `R`.
Two transcriptions related by a monoidal natural isomorphism read out the same element of
`End (𝟙_ (ModuleCat R))` on every closed diagram, an element of `Aut⊗(τ₁)` is the identity on
`τ₁ 𝟙`, and an open endomorphism is carried to its conjugate by the comparison.

Stage `T3` (`ModuleCat`); everything except the choice of target is in the `T0` module.
No `classical`, no `sorry`, no axioms.

## References

* [deligne1990] P. Deligne, *Catégories tannakiennes*, Grothendieck Festschrift II (1990).
* [egno2015] P. Etingof, S. Gelaki, D. Nikshych, V. Ostrik, *Tensor Categories*, AMS 2015, §5.
-/

set_option autoImplicit false

namespace QOU.Core.TranscriptionClosedReadout

open CategoryTheory MonoidalCategory QOU.PreTranscription.T0ClosedDiagramGauge

universe v u w

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] {R : Type w} [CommRing R]

/-- **Closed diagrams are transcription-independent; open diagrams are conjugated.** -/
theorem transcription_closed_readout (τ₁ τ₂ : C ⥤ ModuleCat.{w} R) [τ₁.Monoidal] [τ₂.Monoidal]
    (η : τ₁ ≅ τ₂) [NatTrans.IsMonoidal η.hom] :
    (∀ (g : τ₁ ⟶ τ₁) [NatTrans.IsMonoidal g], g.app (𝟙_ C) = 𝟙 (τ₁.obj (𝟙_ C))) ∧
    (∀ s : 𝟙_ C ⟶ 𝟙_ C, scalarReadout τ₁ s = scalarReadout τ₂ s) ∧
    (∀ {X : C} (f : X ⟶ X), τ₂.map f = η.inv.app X ≫ τ₁.map f ≫ η.hom.app X) := by
  obtain ⟨h1, -, -, h3⟩ := closed_diagram_gauge_invariance τ₁ τ₂
  refine ⟨h1, (h3 η.hom).1, fun {X} f => ?_⟩
  rw [(h3 η.hom).2 f, Iso.inv_hom_id_app_assoc]

end QOU.Core.TranscriptionClosedReadout
