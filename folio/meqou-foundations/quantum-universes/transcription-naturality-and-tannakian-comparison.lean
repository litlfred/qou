/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Core.FunctorialQOUModelsAndNaturality

/-!
# Co-located Formalization — Transcription Naturality and Tannakian Comparison

Co-located sibling for `#prop:transcription-naturality-tannakian-comparison`, witnessing:
1. `ObservableQuotient.observableQuotient_factorization` &
   `symmetric_braided_fibre_forces_involutive_braiding`;
2. `tannakianEndComparison` & `matrixCoeffMap_dinatural`;
3. `monoidalAut_app_unit_eq_id` & `preserves_altVolume2_iff_det_eq_one`;
4. `baseChange_preserves_altVolume2` & `tannakian_gauge_and_baseChange_naturality`.

-- Ref: [ulbrich1990] K.-H. Ulbrich, Israel J. Math. 72 (1990), 252–256.
-- Ref: [deligne1990] P. Deligne, Catégories tannakiennes, Grothendieck Festschrift II (1990).
-- Ref: [lusztig1993] G. Lusztig, Introduction to Quantum Groups, Birkhäuser (1993).
-/

set_option autoImplicit false

namespace QOU.QuantumUniverses.TranscriptionNaturalityBlock

open CategoryTheory
open scoped CategoryTheory CategoryTheory.MonoidalCategory
open QOU.Core.DenominatorFreeCommRingFormulations
open QOU.Core.FunctorialModels
open QOU.Core.OntologicalTranscriptionAndCountingTower

universe u v u' v' w w'

/-- Witness projection to `QOU.Core.FunctorialModels.tannakian_gauge_and_baseChange_naturality`
over arbitrary commutative counting rings `[CommRing R]` and `[CommRing S]`. -/
theorem prop_transcription_naturality_tannakian_comparison
    {R : Type w} {S : Type w'} [CommRing R] [CommRing S]
    (M : QUModel.{u, v, u', v', w} R) (φ : R →+* S)
    (I : QouUniversalInput R) :
    (ObservableQuotient.observableProj M.compositeFibre ⋙
        ObservableQuotient.observableBarFibre M.compositeFibre = M.compositeFibre) ∧
      (∀ (g : M.compositeFibre ≅ M.compositeFibre) [NatTrans.IsMonoidal g.hom],
        g.hom.app (𝟙_ M.base.C) = 𝟙 (M.compositeFibre.obj (𝟙_ M.base.C))) ∧
      (∀ A₂ : Matrix (Fin 2) (Fin 2) R,
        ((∀ u v : Fin 2 → R, altVolume2 (A₂.mulVec u) (A₂.mulVec v) = altVolume2 u v) ↔
          A₂.det = 1)) ∧
      (∀ e : End (𝟙_ M.D),
        baseChangeVacuumReadout M φ e = φ (M.unitEndEquiv.symm e)) ∧
      (φ I.hbarQ = (I.map φ).hbarQ ∧
        φ I.barSymmU = (I.map φ).barSymmU ∧
        φ I.convDWeightZ = (I.map φ).convDWeightZ ∧
        φ I.e0OverMe = (I.map φ).e0OverMe ∧
        φ I.eOscOverMe = (I.map φ).eOscOverMe ∧
        φ I.borromeanFactor = (I.map φ).borromeanFactor) :=
  tannakian_gauge_and_baseChange_naturality M φ I

end QOU.QuantumUniverses.TranscriptionNaturalityBlock
