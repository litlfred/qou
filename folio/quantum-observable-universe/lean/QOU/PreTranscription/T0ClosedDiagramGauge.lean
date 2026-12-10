import Mathlib.CategoryTheory.Monoidal.NaturalTransformation
import QOU.PreTranscription.T0RingFree

/-!
# Stage `T0`: closed diagrams read out the same under monoidally related functors

`closed_diagram_gauge_invariance`: a monoidal natural endomorphism of a strong monoidal
functor is the identity on the unit; the scalar readout of a closed diagram is a monoid map and
agrees for any two strong monoidal functors joined by a monoidal natural transformation, which on
an open endomorphism only intertwines.

Stage `T0`: no ground ring, no fibre functor, no `q`, no real or complex numbers, no
`classical`, no `sorry`, no axioms.

## References

* [kassel1995] C. Kassel, *Quantum Groups*, GTM 155, Springer 1995, Ch. XIV.
* [turaev1994] V. G. Turaev, *Quantum invariants of knots and 3-manifolds*, de Gruyter 1994, Ch. I.
* [egno2015] P. Etingof, S. Gelaki, D. Nikshych, V. Ostrik, *Tensor Categories*, AMS 2015,
  §2.10–2.11, §4.7–4.8.
* [selinger2011] P. Selinger, *A survey of graphical languages for monoidal categories*, LNP 813.
* [joyal-street1991] A. Joyal, R. Street, *The geometry of tensor calculus I*, Adv. Math. 88.
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T0ClosedDiagramGauge

open CategoryTheory MonoidalCategory

universe v u v' u'

section Gauge

variable {C : Type u} [Category.{v} C] [MonoidalCategory C]
  {D : Type u'} [Category.{v'} D] [MonoidalCategory D]

/-- The **scalar readout** of a closed diagram `s : 𝟙 ⟶ 𝟙` under a strong monoidal functor
`F`: the closed diagram `F s` of `D`, read through the unit comparison `𝟙_ D ≅ F 𝟙_ C`. -/
def scalarReadout (F : C ⥤ D) [F.Monoidal] (s : 𝟙_ C ⟶ 𝟙_ C) : 𝟙_ D ⟶ 𝟙_ D :=
  Functor.LaxMonoidal.ε F ≫ F.map s ≫ Functor.OplaxMonoidal.η F

theorem scalarReadout_id (F : C ⥤ D) [F.Monoidal] : scalarReadout F (𝟙 (𝟙_ C)) = 𝟙 (𝟙_ D) := by
  simp [scalarReadout]

theorem scalarReadout_comp (F : C ⥤ D) [F.Monoidal] (s t : 𝟙_ C ⟶ 𝟙_ C) :
    scalarReadout F (s ≫ t) = scalarReadout F s ≫ scalarReadout F t := by
  simp [scalarReadout]

/-- The readout of a closed diagram is the same for two strong monoidal functors joined by any
monoidal natural transformation. -/
theorem scalarReadout_eq_of_monoidal (F G : C ⥤ D) [F.Monoidal] [G.Monoidal] (γ : F ⟶ G)
    [NatTrans.IsMonoidal γ] (s : 𝟙_ C ⟶ 𝟙_ C) : scalarReadout F s = scalarReadout G s := by
  have hu : Functor.LaxMonoidal.ε F ≫ γ.app (𝟙_ C) = Functor.LaxMonoidal.ε G :=
    NatTrans.IsMonoidal.unit
  have hη : γ.app (𝟙_ C) ≫ Functor.OplaxMonoidal.η G = Functor.OplaxMonoidal.η F := by
    rw [← cancel_epi (Functor.LaxMonoidal.ε F), reassoc_of% hu, Functor.Monoidal.ε_η,
      Functor.Monoidal.ε_η]
  unfold scalarReadout
  rw [← hu, Category.assoc, ← γ.naturality_assoc, hη]

/-- **Gauge invariance of closed diagrams.**  For strong monoidal functors `F, G : C ⥤ D`:

* every monoidal natural endomorphism `γ` of `F` is the identity on `F 𝟙_ C` (`γ_𝟙 = id`);
* the scalar readout is a monoid map `End (𝟙_ C) → End (𝟙_ D)`;
* any monoidal natural transformation `γ : F ⟶ G` leaves the readout of every closed diagram
  unchanged, whereas on an open endomorphism `f : X ⟶ X` it only intertwines,
  `F f ≫ γ_X = γ_X ≫ G f`. -/
theorem closed_diagram_gauge_invariance (F G : C ⥤ D) [F.Monoidal] [G.Monoidal] :
    (∀ (γ : F ⟶ F) [NatTrans.IsMonoidal γ], γ.app (𝟙_ C) = 𝟙 (F.obj (𝟙_ C))) ∧
    scalarReadout F (𝟙 (𝟙_ C)) = 𝟙 (𝟙_ D) ∧
    (∀ s t : 𝟙_ C ⟶ 𝟙_ C, scalarReadout F (s ≫ t) = scalarReadout F s ≫ scalarReadout F t) ∧
    (∀ (γ : F ⟶ G) [NatTrans.IsMonoidal γ],
      (∀ s : 𝟙_ C ⟶ 𝟙_ C, scalarReadout F s = scalarReadout G s) ∧
      (∀ {X : C} (f : X ⟶ X), F.map f ≫ γ.app X = γ.app X ≫ G.map f)) := by
  refine ⟨fun γ _ => QOU.PreTranscription.T0RingFree.monoidalNatEnd_app_unit_eq_id F γ, scalarReadout_id F,
    scalarReadout_comp F, fun γ _ => ⟨scalarReadout_eq_of_monoidal F G γ, fun f => γ.naturality f⟩⟩

/-- **Two monoidally isomorphic functors.**  For a monoidal natural isomorphism `η : F ≅ G` of
strong monoidal functors (for instance two transcriptions `C ⥤ ModuleCat R`): every monoidal
natural endomorphism of `F` is the identity on `𝟙`, the readouts of closed diagrams agree, and an
open endomorphism is carried to its conjugate, `G f = η⁻¹_X ≫ F f ≫ η_X`. -/
theorem closed_readout_of_monoidal_iso (F G : C ⥤ D) [F.Monoidal] [G.Monoidal] (η : F ≅ G)
    [NatTrans.IsMonoidal η.hom] :
    (∀ (g : F ⟶ F) [NatTrans.IsMonoidal g], g.app (𝟙_ C) = 𝟙 (F.obj (𝟙_ C))) ∧
    (∀ s : 𝟙_ C ⟶ 𝟙_ C, scalarReadout F s = scalarReadout G s) ∧
    (∀ {X : C} (f : X ⟶ X), G.map f = η.inv.app X ≫ F.map f ≫ η.hom.app X) := by
  obtain ⟨h1, -, -, h3⟩ := closed_diagram_gauge_invariance F G
  refine ⟨h1, (h3 η.hom).1, fun {X} f => ?_⟩
  rw [(h3 η.hom).2 f, Iso.inv_hom_id_app_assoc]

end Gauge

end QOU.PreTranscription.T0ClosedDiagramGauge
