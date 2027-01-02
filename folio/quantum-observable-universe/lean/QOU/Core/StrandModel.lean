import QOU.Core.StrandUniverse
import QOU.Core.FunctorialQOUModelsAndNaturality
import MathlibExt.LinearTensorPairs

set_option autoImplicit false

/-!
# A model with a prescribed loop value and an invariant Haar integral

Let `N` be a model of a quantum universe over a commutative ring `R` that satisfies rigidity, non-degenerate Haar integration,
observability and the volume constraint (`AchiralQOUModel`), and let `S` be a strand category (`MathlibExt.StrandCategory`) whose
modules contain `R` as a direct summand.  `extendA S hS N` is a model with the same conditions.

* Its ring-free universe `baseU` lives on the product category `S.C × C`, with Hopf–Haar object `(𝟙, A)` and frame coaction
  `(λ⁻¹, δ)`; its transcribed category is the tensor product `LinTensor R S.C D`.
* `hopf`: the Hopf–Haar object `(𝟙, A)` carries the two-sided invariant integral of `A`.
* `loop_extendA`, `chirality_extendA`: the loop value is that of `S`, and the two crossings differ exactly if they do in `S`.
* `old_objects_extendA`: `X ↦ (𝟙, X)` is fully faithful, and its image passes freely around the fundamental object.
* `truncation`: a finite-rank truncation of `A` gives one of `(𝟙, A)`.
-/

namespace QOU

open CategoryTheory MonoidalCategory
open _root_.MathlibExt _root_.MathlibExt.LinTensor _root_.MathlibExt.StrandCategory
open MathlibExt.FibreLoopScalar
open QOU.Core.FunctorialModels

universe u v u' v' u'' v'' w

namespace StrandModel

attribute [local instance] cat mon pre lin monPre monLin braided balanced rigid fibreMon fibreAdd fibreLin

variable {R : Type w} [CommRing R]

section UnitObject

variable {C : Type u'} [Category.{v'} C] [MonoidalCategory C]

theorem unit_haar_left : (λ_ (𝟙_ C)).inv ≫ 𝟙_ C ◁ 𝟙 (𝟙_ C) ≫ (ρ_ (𝟙_ C)).hom = 𝟙 (𝟙_ C) ≫ 𝟙 (𝟙_ C) := by
  rw [← unitors_equal]; simp

theorem unit_haar_right : (λ_ (𝟙_ C)).inv ≫ 𝟙 (𝟙_ C) ▷ 𝟙_ C ≫ (λ_ (𝟙_ C)).hom = 𝟙 (𝟙_ C) ≫ 𝟙 (𝟙_ C) := by simp

theorem unit_coaction_counit (X : C) : (λ_ X).inv ≫ 𝟙 (𝟙_ C) ▷ X ≫ (λ_ X).hom = 𝟙 X := by simp

end UnitObject

section Hopf

variable {C : Type u'} [Category.{v'} C] [Preadditive C] [Linear R C] [MonoidalCategory C] [MonoidalPreadditive C]
  [MonoidalLinear R C] [BraidedCategory C] {D : Type u} [Category.{v} D] [Preadditive D] [Linear R D] [MonoidalCategory D]
  [MonoidalPreadditive D] [MonoidalLinear R D] [BraidedCategory D]

/-- The Hopf–Haar object `(𝟙, A)`, with the invariant integral of `A`. -/
noncomputable def hopf (H : HopfHaarData D) : HopfHaarData (LinTensor R C D) where
  obj := inr R C H.obj
  mul := pure (X := inr R C H.obj ⊗ inr R C H.obj) (Y := inr R C H.obj) (λ_ (𝟙_ C)).hom H.mul
  unit := pure (X := 𝟙_ (LinTensor R C D)) (Y := inr R C H.obj) (𝟙 _) H.unit
  comul := pure (X := inr R C H.obj) (Y := inr R C H.obj ⊗ inr R C H.obj) (λ_ (𝟙_ C)).inv H.comul
  counit := pure (X := inr R C H.obj) (Y := 𝟙_ (LinTensor R C D)) (𝟙 _) H.counit
  antipode := pure (X := inr R C H.obj) (Y := inr R C H.obj) (𝟙 _) H.antipode
  haarIntegral := pure (X := inr R C H.obj) (Y := 𝟙_ (LinTensor R C D)) (𝟙 _) H.haarIntegral
  one_mul := by
    simp only [pure_comp, pure_whiskerRight, leftUnitor_hom_eq]
    exact congrArg₂ (fun x y => pure (X := 𝟙_ _ ⊗ inr R C H.obj) (Y := inr R C H.obj) x y) StrandUniverse.unit_one_mul H.one_mul
  mul_one := by
    simp only [pure_comp, whiskerLeft_pure, rightUnitor_hom_eq]
    exact congrArg₂ (fun x y => pure (X := inr R C H.obj ⊗ 𝟙_ _) (Y := inr R C H.obj) x y) StrandUniverse.unit_mul_one H.mul_one
  mul_assoc := by
    simp only [pure_comp, whiskerLeft_pure, pure_whiskerRight, associator_hom_eq]
    exact congrArg₂ (fun x y => pure (X := (inr R C H.obj ⊗ inr R C H.obj) ⊗ inr R C H.obj) (Y := inr R C H.obj) x y)
      (by monoidal) H.mul_assoc
  counit_comul := by
    simp only [pure_comp, pure_whiskerRight, leftUnitor_inv_eq]
    exact congrArg₂ (fun x y => pure (X := inr R C H.obj) (Y := 𝟙_ _ ⊗ inr R C H.obj) x y) StrandUniverse.unit_counit_comul H.counit_comul
  comul_counit := by
    simp only [pure_comp, whiskerLeft_pure, rightUnitor_inv_eq]
    exact congrArg₂ (fun x y => pure (X := inr R C H.obj) (Y := inr R C H.obj ⊗ 𝟙_ _) x y) StrandUniverse.unit_comul_counit H.comul_counit
  comul_assoc := by
    simp only [pure_comp, whiskerLeft_pure, pure_whiskerRight, associator_hom_eq]
    exact congrArg₂ (fun x y => pure (X := inr R C H.obj) (Y := inr R C H.obj ⊗ (inr R C H.obj ⊗ inr R C H.obj)) x y)
      (by monoidal) H.comul_assoc
  antipode_anti_mul := by
    simp only [pure_comp, pure_tensorHom, braiding_hom_eq]
    exact congrArg₂ (fun x y => pure (X := inr R C H.obj ⊗ inr R C H.obj) (Y := inr R C H.obj) x y)
      StrandUniverse.unit_anti_mul H.antipode_anti_mul
  antipode_anti_comul := by
    simp only [pure_comp, pure_tensorHom, braiding_hom_eq]
    exact congrArg₂ (fun x y => pure (X := inr R C H.obj) (Y := inr R C H.obj ⊗ inr R C H.obj) x y)
      StrandUniverse.unit_anti_comul H.antipode_anti_comul
  antipode_unit := by
    simp only [pure_comp]
    exact congrArg₂ (fun x y => pure (X := 𝟙_ _) (Y := inr R C H.obj) x y) (by simp) H.antipode_unit
  antipode_counit := by
    simp only [pure_comp]
    exact congrArg₂ (fun x y => pure (X := inr R C H.obj) (Y := 𝟙_ _) x y) (by simp) H.antipode_counit
  antipode_haarIntegral := by
    simp only [pure_comp]
    exact congrArg₂ (fun x y => pure (X := inr R C H.obj) (Y := 𝟙_ _) x y) (by simp) H.antipode_haarIntegral
  haar_left_invariant := by
    simp only [pure_comp, whiskerLeft_pure, rightUnitor_hom_eq]
    exact congrArg₂ (fun x y => pure (X := inr R C H.obj) (Y := inr R C H.obj) x y) unit_haar_left H.haar_left_invariant
  haar_right_invariant := by
    simp only [pure_comp, pure_whiskerRight, leftUnitor_hom_eq]
    exact congrArg₂ (fun x y => pure (X := inr R C H.obj) (Y := inr R C H.obj) x y) unit_haar_right H.haar_right_invariant
  haar_normalisable := by
    have := H.haar_normalisable
    rw [pure_comp]
    have h := (pureIso (R := R) (X := 𝟙_ (LinTensor R C D)) (Y := 𝟙_ (LinTensor R C D)) (Iso.refl (𝟙_ C))
      (asIso (H.unit ≫ H.haarIntegral))).isIso_hom
    rw [Category.comp_id]
    exact h

end Hopf

/-! ### The fundamental object `(V, E)` for an object `E ≅ 𝟙` -/

section Fundamental

variable (S : StrandCategory.{u', v', w} R) {D : Type u} [Category.{v} D] [Preadditive D] [Linear R D] [MonoidalCategory D]
  [MonoidalPreadditive D] [MonoidalLinear R D] {E : D} (e : 𝟙_ D ≅ E)

/-- `(V, 𝟙) ≅ (V, E)`. -/
noncomputable def str : S.strand D ≅ (⟨S.V, E⟩ : LinTensor R S.C D) :=
  pureIso (X := S.strand D) (Y := ⟨S.V, E⟩) (Iso.refl S.V) e

/-- The cap on `(V, E)`. -/
noncomputable def capE : (⟨S.V, E⟩ ⊗ ⟨S.V, E⟩ : LinTensor R S.C D) ⟶ 𝟙_ _ := ((str S e).inv ⊗ₘ (str S e).inv) ≫ S.cap' D

/-- The cup on `(V, E)`. -/
noncomputable def cupE : 𝟙_ _ ⟶ (⟨S.V, E⟩ ⊗ ⟨S.V, E⟩ : LinTensor R S.C D) := S.cup' D ≫ ((str S e).hom ⊗ₘ (str S e).hom)

/-- Transport of the first snake identity along an isomorphism. -/
theorem snake_left_iso {K : Type*} [Category K] [MonoidalCategory K] {X Y : K} (i : X ≅ Y) (c : 𝟙_ K ⟶ X ⊗ X) (d : X ⊗ X ⟶ 𝟙_ K)
    (h : (λ_ X).inv ≫ c ▷ X ≫ (α_ _ _ _).hom ≫ X ◁ d ≫ (ρ_ X).hom = 𝟙 X) :
    (λ_ Y).inv ≫ (c ≫ (i.hom ⊗ₘ i.hom)) ▷ Y ≫ (α_ _ _ _).hom ≫ Y ◁ ((i.inv ⊗ₘ i.inv) ≫ d) ≫ (ρ_ Y).hom = 𝟙 Y := by
  have h1 : 𝟙_ K ◁ i.hom ≫ (c ≫ (i.hom ⊗ₘ i.hom)) ▷ Y = c ▷ X ≫ ((i.hom ⊗ₘ i.hom) ⊗ₘ i.hom) := by
    rw [whisker_exchange, comp_whiskerRight, tensorHom_def (i.hom ⊗ₘ i.hom), Category.assoc]
  have h2 : (i.hom ⊗ₘ (i.hom ⊗ₘ i.hom)) ≫ Y ◁ ((i.inv ⊗ₘ i.inv) ≫ d) = X ◁ d ≫ i.hom ▷ 𝟙_ K := by
    rw [← id_tensorHom, tensorHom_comp_tensorHom, Category.comp_id, tensorHom_comp_tensorHom_assoc, Iso.hom_inv_id,
      id_tensorHom_id, Category.id_comp, tensorHom_def']
  rw [← cancel_epi i.hom, ← cancel_mono i.inv, Category.comp_id, Iso.hom_inv_id]
  calc _ = (i.hom ≫ (λ_ Y).inv) ≫ (c ≫ (i.hom ⊗ₘ i.hom)) ▷ Y ≫ (α_ _ _ _).hom ≫ Y ◁ ((i.inv ⊗ₘ i.inv) ≫ d) ≫
        (ρ_ Y).hom ≫ i.inv := by simp only [Category.assoc]
    _ = (λ_ X).inv ≫ c ▷ X ≫ (α_ _ _ _).hom ≫ X ◁ d ≫ (ρ_ X).hom := by
      rw [leftUnitor_inv_naturality, Category.assoc, reassoc_of% h1, associator_naturality_assoc, reassoc_of% h2,
        rightUnitor_naturality_assoc, Iso.hom_inv_id, Category.comp_id]
    _ = 𝟙 X := h

/-- Transport of the second snake identity along an isomorphism. -/
theorem snake_right_iso {K : Type*} [Category K] [MonoidalCategory K] {X Y : K} (i : X ≅ Y) (c : 𝟙_ K ⟶ X ⊗ X) (d : X ⊗ X ⟶ 𝟙_ K)
    (h : (ρ_ X).inv ≫ X ◁ c ≫ (α_ _ _ _).inv ≫ d ▷ X ≫ (λ_ X).hom = 𝟙 X) :
    (ρ_ Y).inv ≫ Y ◁ (c ≫ (i.hom ⊗ₘ i.hom)) ≫ (α_ _ _ _).inv ≫ ((i.inv ⊗ₘ i.inv) ≫ d) ▷ Y ≫ (λ_ Y).hom = 𝟙 Y := by
  have h1 : i.hom ▷ 𝟙_ K ≫ Y ◁ (c ≫ (i.hom ⊗ₘ i.hom)) = X ◁ c ≫ (i.hom ⊗ₘ (i.hom ⊗ₘ i.hom)) := by
    rw [MonoidalCategory.whiskerLeft_comp, ← whisker_exchange_assoc, tensorHom_def i.hom (i.hom ⊗ₘ i.hom)]
  have h2 : ((i.hom ⊗ₘ i.hom) ⊗ₘ i.hom) ≫ ((i.inv ⊗ₘ i.inv) ≫ d) ▷ Y = d ▷ X ≫ 𝟙_ K ◁ i.hom := by
    rw [← tensorHom_id, tensorHom_comp_tensorHom, Category.comp_id, tensorHom_comp_tensorHom_assoc, Iso.hom_inv_id,
      id_tensorHom_id, Category.id_comp, tensorHom_def]
  rw [← cancel_epi i.hom, ← cancel_mono i.inv, Category.comp_id, Iso.hom_inv_id]
  calc _ = (i.hom ≫ (ρ_ Y).inv) ≫ Y ◁ (c ≫ (i.hom ⊗ₘ i.hom)) ≫ (α_ _ _ _).inv ≫ ((i.inv ⊗ₘ i.inv) ≫ d) ▷ Y ≫
        (λ_ Y).hom ≫ i.inv := by simp only [Category.assoc]
    _ = (ρ_ X).inv ≫ X ◁ c ≫ (α_ _ _ _).inv ≫ d ▷ X ≫ (λ_ X).hom := by
      rw [rightUnitor_inv_naturality, Category.assoc, reassoc_of% h1, associator_inv_naturality_assoc, reassoc_of% h2,
        leftUnitor_naturality_assoc, Iso.hom_inv_id, Category.comp_id]
    _ = 𝟙 X := h

theorem epi_capE [Epi (S.cap' D)] : Epi (capE S e) := epi_comp _ _

variable [BraidedCategory D]

/-- The cap is an eigenvector of the crossing of `(V, E)`. -/
theorem braiding_capE : (β_ (⟨S.V, E⟩ : LinTensor R S.C D) ⟨S.V, E⟩).hom ≫ capE S e = (-S.sInv) • capE S e := by
  rw [capE, ← Category.assoc, ← BraidedCategory.braiding_naturality, Category.assoc, S.braiding_cap', Linear.comp_smul]

include e in
theorem twist_VE [BalancedCategory D] :
    BalancedCategory.twist (⟨S.V, E⟩ : LinTensor R S.C D) = S.s • 𝟙 (⟨S.V, E⟩ : LinTensor R S.C D) := by
  rw [← cancel_epi (str S e).hom, ← BalancedCategory.twist_naturality, S.twist_strand, Linear.smul_comp, Linear.comp_smul,
    Category.id_comp, Category.comp_id]

end Fundamental

/-! ### The ring-free universe of pairs -/

section Base

variable {C : Type u'} [Category.{v'} C] [MonoidalCategory C] [BraidedCategory C] {B : Type u} [Category.{v} B]
  [MonoidalCategory B] [BraidedCategory B]

/-- The Hopf–Haar object `(𝟙, A)` of the category of pairs. -/
def prodHopf (H : HopfHaarData B) : HopfHaarData (C × B) where
  obj := (𝟙_ C, H.obj)
  mul := ((λ_ (𝟙_ C)).hom, H.mul)
  unit := (𝟙 _, H.unit)
  comul := ((λ_ (𝟙_ C)).inv, H.comul)
  counit := (𝟙 _, H.counit)
  antipode := (𝟙 _, H.antipode)
  haarIntegral := (𝟙 _, H.haarIntegral)
  one_mul := Prod.ext StrandUniverse.unit_one_mul H.one_mul
  mul_one := Prod.ext StrandUniverse.unit_mul_one H.mul_one
  mul_assoc := Prod.ext (by
    change (λ_ (𝟙_ C)).hom ▷ 𝟙_ C ≫ (λ_ (𝟙_ C)).hom =
      (α_ (𝟙_ C) (𝟙_ C) (𝟙_ C)).hom ≫ 𝟙_ C ◁ (λ_ (𝟙_ C)).hom ≫ (λ_ (𝟙_ C)).hom
    monoidal) H.mul_assoc
  counit_comul := Prod.ext StrandUniverse.unit_counit_comul H.counit_comul
  comul_counit := Prod.ext StrandUniverse.unit_comul_counit H.comul_counit
  comul_assoc := Prod.ext (by
    change (λ_ (𝟙_ C)).inv ≫ 𝟙_ C ◁ (λ_ (𝟙_ C)).inv =
      (λ_ (𝟙_ C)).inv ≫ (λ_ (𝟙_ C)).inv ▷ 𝟙_ C ≫ (α_ (𝟙_ C) (𝟙_ C) (𝟙_ C)).hom
    monoidal) H.comul_assoc
  antipode_anti_mul := Prod.ext StrandUniverse.unit_anti_mul H.antipode_anti_mul
  antipode_anti_comul := Prod.ext StrandUniverse.unit_anti_comul H.antipode_anti_comul
  antipode_unit := Prod.ext (Category.comp_id _) H.antipode_unit
  antipode_counit := Prod.ext (Category.comp_id _) H.antipode_counit
  antipode_haarIntegral := Prod.ext (Category.comp_id _) H.antipode_haarIntegral
  haar_left_invariant := Prod.ext unit_haar_left H.haar_left_invariant
  haar_right_invariant := Prod.ext unit_haar_right H.haar_right_invariant
  haar_normalisable :=
    have := H.haar_normalisable
    ⟨⟨(𝟙 _, inv (H.unit ≫ H.haarIntegral)), Prod.ext (by simp) (IsIso.hom_inv_id (H.unit ≫ H.haarIntegral)),
      Prod.ext (by simp) (IsIso.inv_hom_id (H.unit ≫ H.haarIntegral))⟩⟩

end Base

variable (S : StrandCategory.{u', v', w} R)

/-- The ring-free quantum universe of pairs of an object of the strand category and one of the universe `U`. -/
def baseU (U : RingFreeQuantumUniverse.{u, v}) : RingFreeQuantumUniverse.{max u' u, max v' v} where
  C := S.C × U.C
  hopfHaar := prodHopf U.hopfHaar
  aetherCoaction :=
    { app := fun X => ((λ_ X.1).inv, U.aetherCoaction.app X.2)
      naturality := fun _ _ f => Prod.ext (leftUnitor_inv_naturality f.1) (U.aetherCoaction.naturality f.2) }
  coaction_coassoc X := Prod.ext (by
    change (λ_ X.1).inv ≫ 𝟙_ S.C ◁ (λ_ X.1).inv =
      (λ_ X.1).inv ≫ (λ_ (𝟙_ S.C)).inv ▷ X.1 ≫ (α_ (𝟙_ S.C) (𝟙_ S.C) X.1).hom
    monoidal) (U.coaction_coassoc X.2)
  coaction_counit X := Prod.ext (unit_coaction_counit X.1) (U.coaction_counit X.2)

variable (M : QUModel.{u, v, u'', v'', w} R)

instance preM : MonoidalPreadditive M.D := monoidalPreadditive_of_faithful M.fibre
instance linM : MonoidalLinear R M.D := MonoidalLinear.ofFaithful (R := R) M.fibre

/-- The transcription functor on pairs. -/
noncomputable def transF : S.C × M.base.C ⥤ LinTensor R S.C M.D := (𝟭 S.C).prod M.transcribe ⋙ pairF R S.C M.D

noncomputable instance instTransFMonoidal : (transF S M).Monoidal :=
  inferInstanceAs ((𝟭 S.C).prod M.transcribe ⋙ pairF R S.C M.D).Monoidal

/-- **The model of a quantum universe** on the tensor product of the two categories. -/
noncomputable def extendU : QUModel.{max u' u, max v' v, max u' u'', max v' v'', w} R where
  base := baseU S M.base
  D := LinTensor R S.C M.D
  transcribe := transF S M
  transcribeMonoidal := instTransFMonoidal S M
  fibre := LinTensor.fibre S.fibre M.fibre
  fibreFaithful := fibre_faithful _ _ S.independent
  transcribedHopfHaar := hopf M.transcribedHopfHaar
  transcribedObjIso := pureIso (X := inr R S.C M.transcribedHopfHaar.obj) (Y := ⟨𝟙_ S.C, M.transcribe.obj M.base.hopfHaar.obj⟩)
    (Iso.refl _) M.transcribedObjIso
  unitEndEquiv := M.unitEndEquiv.trans (endUnit S.scalarUnit)
  differentialForms := forkPure (X := inr R S.C M.transcribedHopfHaar.obj ⊗ inr R S.C M.transcribedHopfHaar.obj)
    (Y := inr R S.C M.transcribedHopfHaar.obj) (λ_ (𝟙_ S.C)) M.transcribedHopfHaar.mul M.differentialForms
  differentialForms_isLimit := forkPureIsLimit S.freeHoms
    (X := inr R S.C M.transcribedHopfHaar.obj ⊗ inr R S.C M.transcribedHopfHaar.obj)
    (Y := inr R S.C M.transcribedHopfHaar.obj) (λ_ (𝟙_ S.C)) M.transcribedHopfHaar.mul M.differentialForms
    M.differentialForms_isLimit

/-- The object `(V, T(𝟙))` is the fundamental object of the new model; `T(𝟙)` is the unit object. -/
noncomputable abbrev unitIso : 𝟙_ M.D ≅ M.transcribe.obj (𝟙_ M.base.C) := Functor.Monoidal.εIso M.transcribe

/-- An object with a dual in each member has a dual. -/
theorem rigid_pair (Z : S.C) (X : M.D) (h : Nonempty (HasLeftDual X) ∧ Nonempty (HasRightDual X)) :
    Nonempty (HasLeftDual (⟨Z, X⟩ : LinTensor R S.C M.D)) ∧ Nonempty (HasRightDual (⟨Z, X⟩ : LinTensor R S.C M.D)) := by
  obtain ⟨⟨h1⟩, ⟨h2⟩⟩ := h
  refine ⟨⟨@HasLeftDual.mk _ _ _ _ ⟨ᘁZ, ᘁX⟩ ?_⟩, ⟨@HasRightDual.mk _ _ _ _ ⟨Zᘁ, Xᘁ⟩ ?_⟩⟩
  · exact @purePairing _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ ⟨ᘁZ, ᘁX⟩ ⟨Z, X⟩ (inferInstanceAs (ExactPairing (ᘁZ) Z))
      (inferInstanceAs (ExactPairing (ᘁX) X))
  · exact @purePairing _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ ⟨Z, X⟩ ⟨Zᘁ, Xᘁ⟩ (inferInstanceAs (ExactPairing Z Zᘁ))
      (inferInstanceAs (ExactPairing X Xᘁ))

/-- The evaluation pairing of the new Hopf–Haar object is that of the old one, tensored with the unit object. -/
theorem ev_hopf (H : HopfHaarData M.D) :
    (hopf (C := S.C) H).ev = pure (X := inr R S.C H.obj ⊗ inr R S.C H.obj) (Y := 𝟙_ (LinTensor R S.C M.D)) (λ_ (𝟙_ S.C)).hom H.ev :=
  (pure_comp ..).trans (congrArg (fun f => pure (X := inr R S.C H.obj ⊗ inr R S.C H.obj) (Y := 𝟙_ (LinTensor R S.C M.D)) f (H.mul ≫ H.haarIntegral))
    (Category.comp_id (λ_ (𝟙_ S.C)).hom))

set_option backward.isDefEq.respectTransparency false in
/-- **The model of a quantum observable universe** on the tensor product of the two categories. The Hopf–Haar object, with its
invariant integral, and the adjoint object come from `N`, and the fundamental object and the volume form come from `S`. -/
noncomputable def extendA (hS : UnitSummand R S.fibre) (N : AchiralQOUModel.{u, v, u'', v'', w} R) :
    AchiralQOUModel.{max u' u, max v' v, max u' u'', max v' v'', w} R :=
  haveI := N.adjoint_mono
  { toQUModel := extendU S N.toQUModel
    rigid := fun W hf hp => by
      obtain ⟨i, r, h⟩ := hS W.fst
      exact rigid_pair S N.toQUModel W.fst W.snd (N.rigid W.snd (finite_snd N.fibre i r h W.snd hf)
        (projective_snd N.fibre i r h W.snd hp))
    haarPairing_nondeg := formOf_inr_injective S.fibre N.fibre N.transcribedHopfHaar.ev (ev_hopf S N.toQUModel _) _
      (fun _ _ => rfl) N.haarPairing_nondeg _ fun _ _ => rfl
    adjointObj := inr R S.C N.adjointObj
    adjointIncl := second (𝟙_ S.C) N.adjointIncl
    adjoint_mono := mono_second S.freeHoms (𝟙_ S.C) N.adjointIncl
    adjoint_augmented := by
      change second (𝟙_ S.C) N.adjointIncl ≫ pure (X := inr R S.C N.transcribedHopfHaar.obj) (Y := 𝟙_ (LinTensor R S.C N.D)) _ _ = 0
      rw [second, pure_comp, N.adjoint_augmented, pure_zero_right]
    adjoint_nontrivial := fun h => N.adjoint_nontrivial (pure_injective S.scalarUnit (h.trans (pure_zero_right _).symm))
    adjoint_vanishing := ⟨fun f g => by
      obtain ⟨f', rfl⟩ := exists_pure S.scalarUnit (A := 𝟙_ N.D) (B := N.adjointObj) f
      obtain ⟨g', rfl⟩ := exists_pure S.scalarUnit (A := 𝟙_ N.D) (B := N.adjointObj) g
      exact congrArg _ (N.adjoint_vanishing.elim f' g')⟩
    fundamentalSource := (S.V, 𝟙_ N.base.C)
    exteriorSquare := 𝟙_ (LinTensor R S.C N.D)
    exteriorSquareProj := capE S (unitIso N.toQUModel)
    exteriorSquare_epi := haveI := S.epi_cap' N.D N.fibre; epi_capE S (unitIso N.toQUModel)
    volumeIso := Iso.refl _
    twistScalar := S.s
    twistScalarInv := S.sInv
    twistScalar_mul_inv := S.s_mul
    twist_fundamental := twist_VE S (unitIso N.toQUModel)
    exteriorSquare_antisym := braiding_capE S (unitIso N.toQUModel)
    coform := cupE S (unitIso N.toQUModel)
    coform_snake_left := by
      rw [Iso.refl_hom, Category.comp_id]; exact snake_left_iso _ _ _ (S.snake_left' N.D)
    coform_snake_right := by
      rw [Iso.refl_hom, Category.comp_id]; exact snake_right_iso _ _ _ (S.snake_right' N.D)
    vacuumNoetherian := by
      have := MathlibExt.VacuumAlgebra.isNoetherianRing_of_vac _ N.vacuumNoetherian
      exact MathlibExt.VacuumAlgebra.isNoetherianAlg_of_le_two S.rank_le (basisOfIso (LinTensor.fibre S.fibre N.fibre) (str S (unitIso N.toQUModel))
          (S.strandBasis N.D N.fibre))
        (MathlibExt.VacuumAlgebra.nondegenerate_of_snake _ _ _
          (snake_transport (LinTensor.fibre S.fibre N.fibre) _ _
            (snake_left_iso (str S (unitIso N.toQUModel)) _ _ (S.snake_left' N.D)))) }

variable (hS : UnitSummand R S.fibre) (N : AchiralQOUModel.{u, v, u'', v'', w} R)

/-- **The loop value** of the new model is that of the strand category. -/
theorem loop_extendA {d : R} (h : S.cup ≫ S.cap = d • 𝟙 (𝟙_ S.C)) :
    (extendA S hS N).coform ≫ (extendA S hS N).exteriorSquareProj ≫ (extendA S hS N).volumeIso.hom =
      d • 𝟙 (𝟙_ (extendA S hS N).D) := by
  change cupE S (unitIso N.toQUModel) ≫ capE S (unitIso N.toQUModel) ≫ 𝟙 _ = d • 𝟙 _
  rw [Category.comp_id, cupE, capE, Category.assoc, ← Category.assoc (_ ⊗ₘ _) (_ ⊗ₘ _), tensorHom_comp_tensorHom, Iso.hom_inv_id,
    id_tensorHom_id, Category.id_comp, S.cup_cap' N.D h]
  rfl

/-- **The two crossings of the fundamental object** of the new model differ exactly if those of the strand differ. -/
theorem chirality_extendA [S.fibre.Faithful] :
    ((extendA S hS N).compositeFibre.map
        (β_ (extendA S hS N).fundamentalSource (extendA S hS N).fundamentalSource).hom ≠
      (extendA S hS N).compositeFibre.map
        (β_ (extendA S hS N).fundamentalSource (extendA S hS N).fundamentalSource).inv) ↔
      (β_ S.V S.V).hom ≠ (β_ S.V S.V).inv := by
  let I := 𝟙_ N.base.C
  have h2 : (β_ I I).inv = 𝟙 _ := by
    rw [← cancel_epi (β_ I I).hom, Iso.hom_inv_id, unit_braiding, Category.comp_id]
  refine not_congr ⟨fun h => ?_, fun h => ?_⟩
  · change S.fibre.map (β_ S.V S.V).hom ⊗ₘ N.fibre.map (N.transcribe.map (β_ I I).hom) =
      S.fibre.map (β_ S.V S.V).inv ⊗ₘ N.fibre.map (N.transcribe.map (β_ I I).inv) at h
    rw [h2, unit_braiding, CategoryTheory.Functor.map_id, CategoryTheory.Functor.map_id, tensorHom_id, tensorHom_id] at h
    exact S.fibre.map_injective (whiskerRight_cancel
      (N.fibre.mapIso (N.transcribe.mapIso (λ_ I) ≪≫ (unitIso N.toQUModel).symm) ≪≫ (Functor.Monoidal.εIso N.fibre).symm) h)
  · exact congrArg (extendA S hS N).compositeFibre.map (Prod.ext h ((unit_braiding (C := N.base.C)).trans h2.symm))

/-- If the double crossing of `V` with `X` is the identity, so is that of an isomorphic object with `X`. -/
theorem double_braiding_iso {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C] {V W X : C} (i : V ≅ W)
    (h : (β_ V X).hom ≫ (β_ X V).hom = 𝟙 _) : (β_ W X).hom ≫ (β_ X W).hom = 𝟙 _ := by
  rw [← cancel_epi (i.hom ▷ X), BraidedCategory.braiding_naturality_left_assoc, BraidedCategory.braiding_naturality_right,
    ← Category.assoc, h, Category.id_comp, Category.comp_id]

/-- The new model, when the two crossings of the strand differ. -/
noncomputable def extendM [S.fibre.Faithful] (h : (β_ S.V S.V).hom ≠ (β_ S.V S.V).inv) :
    QOUModel.{max u' u, max v' v, max u' u'', max v' v'', w} R :=
  { toAchiralQOUModel := extendA S hS N
    two_strand_chirality := (chirality_extendA S hS N).2 h }

/-- **The category of `N` is contained in the new one**: `X ↦ (𝟙, X)` is bijective on morphisms, and the double crossing of
the fundamental object with each such object is the identity. -/
theorem old_objects_extendA :
    ∃ J : N.D ⥤ (extendA S hS N).D, (∀ X, J.obj X = (⟨𝟙_ S.C, X⟩ : LinTensor R S.C N.D)) ∧
      (∀ X Y, Function.Bijective (J.map : (X ⟶ Y) → _)) ∧
      ∀ X, (β_ ((extendA S hS N).transcribe.obj (extendA S hS N).fundamentalSource) (J.obj X)).hom ≫
        (β_ (J.obj X) ((extendA S hS N).transcribe.obj (extendA S hS N).fundamentalSource)).hom = 𝟙 _ := by
  refine ⟨{ obj := fun X => inr R S.C X, map := fun g => second (𝟙_ S.C) g, map_id := fun X => rfl,
            map_comp := fun f g => ?_ }, fun X => rfl, fun X Y => ⟨pure_injective S.scalarUnit, fun f => ?_⟩, fun X => ?_⟩
  · change second _ (f ≫ g) = second _ f ≫ second _ g
    rw [second, second, second, pure_comp, Category.comp_id]
  · obtain ⟨g, hg⟩ := exists_pure S.scalarUnit f
    exact ⟨g, hg.symm⟩
  · have h := S.double_braiding_strand N.D X
    exact double_braiding_iso (str S (unitIso N.toQUModel)) h

set_option backward.isDefEq.respectTransparency false in
/-- A finite-rank truncation of the Hopf–Haar object gives one of the new Hopf–Haar object, with equal traces. -/
noncomputable def truncation (P : PeterWeylFrobeniusTruncation N.transcribedHopfHaar) :
    PeterWeylFrobeniusTruncation (extendA S hS N).transcribedHopfHaar where
  truncFrob := StrandUniverse.frob P.truncFrob
  incl := second (𝟙_ S.C) P.incl
  incl_mono := haveI := P.incl_mono; mono_second S.freeHoms (𝟙_ S.C) P.incl
  frobenius_symmetric f := by
    obtain ⟨g, rfl⟩ := exists_pure S.scalarUnit (A := P.truncFrob.obj) (B := P.truncFrob.obj) f
    exact (StrandUniverse.frob_leftTrace P.truncFrob g).trans
      ((congrArg _ (P.frobenius_symmetric g)).trans (StrandUniverse.frob_rightTrace P.truncFrob g).symm)
  ev_compat := by
    change (second (𝟙_ S.C) P.incl ⊗ₘ second (𝟙_ S.C) P.incl) ≫ (hopf (C := S.C) N.transcribedHopfHaar).ev = pure _ _ ≫ pure _ _
    rw [ev_hopf S N.toQUModel, second, pure_tensorHom, pure_comp, pure_comp, P.ev_compat, id_tensorHom_id]
    exact congrArg (fun f => pure (X := inr R S.C P.truncFrob.obj ⊗ inr R S.C P.truncFrob.obj) (Y := 𝟙_ (LinTensor R S.C N.D)) f
      (P.truncFrob.mul ≫ P.truncFrob.frobeniusForm)) ((Category.id_comp (λ_ (𝟙_ S.C)).hom).trans (Category.comp_id _).symm)

end StrandModel

end QOU
