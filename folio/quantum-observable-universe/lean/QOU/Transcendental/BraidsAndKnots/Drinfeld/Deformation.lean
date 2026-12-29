import QOU.Transcendental.BraidsAndKnots.Drinfeld.Plain
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Braided
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Twist

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `D_ℏ` is a case of the general deformation theorem

Bean `qou-tnz5`. For every associator `Ψ` on complete normed `ℂ`-algebras and every transcendental
`ℏ`, the braided monoidal category `DH Ψ ℏ`, built by hand from matrices, is the deformation of the
symmetric category `Plain` along `ℏ t`, with `t` the `sl₂` block Casimir.

Archimedean step: T2 eq_deformed

-- Ref: [drinfeld1990] Leningrad Math. J. 1 (1990) 1419–1457, §2
-/

noncomputable section

namespace QOU.KZ.Drinfeld

open CategoryTheory MonoidalCategory Finset Obj QOU.KZ.BlockResidues QOU.KZ.FuchsianFormal
  QOU.KZ.AssociatorLaws

variable (Ψ : DrinfeldAssociator.Associator.{0}) (c : ℂ) [hc : Fact (Transcendental ℚ c)]

/-- The admissible family of `ℏ t`. -/
abbrev family : AdmFamily (ofFinite Plain (toFinite (ofNormed Ψ))) (Plain.infBraiding.scale c) :=
  transcendentalFamily Plain (toFinite (ofNormed Ψ)) Plain.rationalFamily c hc.out

attribute [local instance] normedRingEndL normedAlgebraEndL

/-- **`D_ℏ` is the deformation of `Plain` along `ℏ t`**: the two monoidal structures are equal, the
braidings agree, and the twist of `D_ℏ`, `exp(iπℏ Ω_X)`, is the deformed twist. -/
theorem eq_deformed :
    (inferInstance : MonoidalCategory (DH Ψ c)) =
      (inferInstance : MonoidalCategory (Deformed (family Ψ c))) ∧
    (∀ X Y : Obj, @BraidedCategory.braiding (DH Ψ c) _ _ _ X Y =
      @BraidedCategory.braiding (Deformed (family Ψ c)) _ _ _ X Y) ∧
    ∀ X : Obj, (AssociatorLaws.twist (Ψ := ofFinite Plain (toFinite (ofNormed Ψ)))
        (Plain.infTwist.scale c) (fun Y => (toFinite (ofNormed Ψ)).mem_dom (X := endAlg Plain Y) _) X).hom.1 =
      NormedSpace.exp (((Real.pi : ℂ) * Complex.I) •
        (c • tsl (univ : Finset (Leaves X)) univ)) := by
  have hom : ∀ X : Plain, (normedClass.{0}).Hom (X := (endAlg Plain X).toNormed)
      (Y := ⟨EndL (Leaves X)⟩) (Plain.val X : End X →+* EndL (Leaves X)) := fun X =>
    ⟨@continuous_finite (End X) (EndL (Leaves X)) (finNormedRing _) (finNormedAlgebra _) _ _ _
      (Plain.val X), (Plain.val X).commutes⟩
  -- the half-twist and the associator, on underlying matrices
  have val_e : ∀ (X : Plain) (A : End X),
      Plain.val X ((ofFinite Plain (toFinite (ofNormed Ψ))).e (X := X) A) =
        expi (-(Plain.val X A)) := fun X A => by
    rw [expi_eq_eπ, neg_neg]
    exact (ofNormed Ψ).map (X := (endAlg Plain X).toNormed) (Y := ⟨EndL (Leaves X)⟩)
      (Plain.val X : End X →+* EndL (Leaves X)) (hom X) A (AddSubgroup.mem_top _)
  have val_Φ : ∀ (X : Plain) (A B : End X) (hA hB) (A' B' : EndL (Leaves X))
      (hA' : NonResonant A') (hB' : NonResonant B'), Plain.val X A = A' → Plain.val X B = B' →
      Plain.val X ((ofFinite Plain (toFinite (ofNormed Ψ))).Φ (X := X) A B hA hB) =
        Ψ.ΦN A' B' hA' hB' := by
    rintro X A B hA hB _ _ hA' hB' rfl rfl
    exact (ofNormed Ψ).map_Φ (X := (endAlg Plain X).toNormed) (Y := ⟨EndL (Leaves X)⟩)
      (Plain.val X : End X →+* EndL (Leaves X)) (hom X) A B hA hB
      (Ψ.adm_of_nonResonant hA') (Ψ.adm_of_nonResonant hB')
  refine ⟨monoidalCategory_eq ?_, fun X Y => Iso.ext (hom_ext ?_), fun X => ?_⟩
  · have key : ∀ X Y Z : Obj, @MonoidalCategoryStruct.associator (DH Ψ c) _ _ X Y Z =
        @MonoidalCategoryStruct.associator (Deformed (family Ψ c)) _ _ X Y Z := fun X Y Z => by
      refine Iso.ext (hom_ext ?_)
      change reidx (assocLegs X Y Z) * ΦB Ψ hc.out _ _ _ =
        reidx (assocLegs X Y Z) * Plain.val _ ((family Ψ c).Φ _ _ _ _)
      rw [ΦB_eq_sl Ψ hc.out (disj_blkXY X Y Z) (disj_blkYZ X Y Z)]
      refine congrArg (reidx (assocLegs X Y Z) * ·) (val_Φ _ _ _ _ _ _ _ _ _ ?_ ?_).symm
      · change kron (c • tsl (bL X Y) (bR X Y)) (1 : EndL (Leaves Z)) = _
        rw [kron_smul_left, kron_tsl_one, bL, bR, Finset.map_map, Finset.map_map]; rfl
      · refine congrArg (fun f => f.asHom.1) ((conj_eq_iff (@MonoidalCategoryStruct.associator Plain _ _ X Y Z)
          (End.of (c • Plain.cas _ _ _ (disj_blkYZ X Y Z)))
          (End.of (MonoidalCategoryStruct.whiskerLeft (C := Plain) X
            (c • Plain.cas _ _ _ (disj_bLR Y Z))))).2 ?_).symm
        change (c • Plain.cas _ _ _ (disj_blkYZ X Y Z)) ≫ _ = _ ≫ MonoidalCategoryStruct.whiskerLeft
          (C := Plain) X (c • Plain.cas _ _ _ (disj_bLR Y Z))
        rw [Linear.smul_comp, MonoidalLinear.whiskerLeft_smul, Linear.comp_smul]
        refine congrArg (c • ·) (hom_ext ?_)
        change reidx (assocLegs X Y Z) * tsl (blkY X Y Z) (blkZ X Y Z) =
          kron (1 : EndL (Leaves X)) (tsl (bL Y Z) (bR Y Z)) * reidx (assocLegs X Y Z)
        rw [one_kron_tsl]
        exact reidx_tsl_of_mem _ (by rintro ((k | k) | k) <;> legs k)
          (by rintro ((k | k) | k) <;> legs k)
    have h : (inferInstance : MonoidalCategory (DH Ψ c)).toMonoidalCategoryStruct =
        (inferInstance : MonoidalCategory (Deformed (family Ψ c))).toMonoidalCategoryStruct := by
      change MonoidalCategoryStruct.mk _ _ _ _ _ _ _ _ = MonoidalCategoryStruct.mk _ _ _ _ _ _ _ _
      congr 1
      funext X Y Z
      exact key X Y Z
    exact h
  · exact congrArg (reidx (swapLegs X Y) * ·) ((val_e _ _).trans (congrArg expi (neg_neg _))).symm
  · exact (val_e _ _).trans (congrArg expi (neg_neg _))

end QOU.KZ.Drinfeld
