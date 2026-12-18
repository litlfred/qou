/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.CategoryTheory.Preadditive.Basic
import MathlibExt.PivotalCategory

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# MathlibExt.PivotalDuality — the pivotor respects duals; quantum traces and the left/right swap

[`PivotalCategory.lean`](PivotalCategory.lean) states a pivotal structure in the literature's sense:
a natural isomorphism `a : 𝟭 C ≅ ᘁᘁ` that is **monoidal** (`pivotor_tensor`, against
`tensorDoubleDualIso`).  This file derives what that buys, and defines the traces.

## Main statements

* `endUnit_comm`, `endUnitCommMonoid`, `endUnitCommRing` — **Eckmann–Hilton**: the scalars
  `End (𝟙_ C)` of any monoidal category commute, so they form a commutative monoid, and a
  commutative ring when `C` is preadditive.  Mathlib v4.24 has neither instance.
* `pivScalar_eq_id` — the pivotor is **normalised on the unit**.  Monoidality is stated for `⊗`
  only; the unit condition is derived from it (as for any monoidal natural *isomorphism*).
* `pivotor_rightDual` — **the pivotor is compatible with duality**: `a_{Xᘁ} = (a_X⁻¹)ᘁ`
  (EGNO, *Tensor Categories*, §4.7).  Derived from `pivotor_tensor` and naturality; no extra field.
* `qTrRight`, `qTrLeft` — the right and left **quantum traces** of an endomorphism, scalars in
  `End (𝟙_ C)`.
* `qTrRight_rightAdjointMate`, `qTrLeft_rightAdjointMate` — **the left/right swap**:
  `tr_R(fᘁ) = tr_L(f)` and `tr_L(fᘁ) = tr_R(f)`.  The dimension form, and
  `qDim(Xᘁ) = qDim(X)` in a spherical category, are in
  `BraidKnotOctonion/SphericalDualDimension.lean`.

## The argument

`pivEv X := (a_X ▷ Xᘁ) ≫ ε_{Xᘁ}` is the evaluation of `Xᘁ ⊣ Xᘁᘁ` transported along the pivotor.
It is dinatural (`pivEv_dinat`, naturality of `a`) and monoidal (`pivEv_tensor`, which is exactly
`pivotor_tensor` read through `tensorDoubleDualIso_inv_evaluation`).  Dinaturality against
`ε_X : Xᘁ ⊗ X ⟶ 𝟙`, monoidality at `(Xᘁ, X)`, the mate of an evaluation
(`rightAdjointMate_evaluation`) and the snake give `(Xᘁ ◁ a_X) ≫ pivEv Xᘁ = ε_X ≫ c` for one
scalar `c`; the same moves at `λ_Z` show `c` is absorbed by every `pivEv`, and the snake at `𝟙`
then forces `c = 1` (`pivScalar_eq_id`).  Pairing against `ε_X` is injective, which turns the
result into `a_{Xᘁ} ≫ (a_X)ᘁ = 𝟙`.

`(𝟙_ C)ᘁ` written directly elaborates through Mathlib's `hasRightDualUnit` (priority 1000), not
`RightRigidCategory.rightDual` (priority 100); the two are not definitionally equal.  `unitDual`
names the rigid one, and the unit's mates are taken with that instance explicitly.

## References

* [egno2015] P. Etingof, S. Gelaki, D. Nikshych, V. Ostrik, *Tensor Categories*, AMS Math. Surveys
  and Monographs 205 (2015), §2.10 (duals under monoidal functors) and §4.7 (pivotal structures,
  traces, `dim_L(V*) = dim_R(V)`).
* [turaev1994] V. G. Turaev, *Quantum invariants of knots and 3-manifolds*, de Gruyter 1994, §I.1.
* Mathlib, `CategoryTheory/Monoidal/Rigid/Basic.lean`, "Future work" (pivotal categories).
-/

namespace MathlibExt

open CategoryTheory MonoidalCategory

universe v u

section Scalars

variable {C : Type u} [Category.{v} C] [MonoidalCategory C]

/-- **Eckmann–Hilton for the monoidal unit.** -/
theorem endUnit_comm (f g : 𝟙_ C ⟶ 𝟙_ C) : f ≫ g = g ≫ f := by
  have h := whisker_exchange f g
  rw [id_whiskerLeft, whiskerRight_id] at h
  simp only [unitors_equal, unitors_inv_equal, Category.assoc, Iso.inv_hom_id_assoc, cancel_epi] at h
  simp only [← Category.assoc] at h
  exact ((cancel_mono _).mp h).symm

/-- A scalar `c : 𝟙 ⟶ 𝟙`, whiskered onto `Y` and pushed through a map `Y ⟶ 𝟙`, comes out as
post-composition with `c`. -/
theorem whiskerRight_scalar_leftUnitor {Y : C} (c : 𝟙_ C ⟶ 𝟙_ C) (h : Y ⟶ 𝟙_ C) :
    (c ▷ Y) ≫ (λ_ Y).hom ≫ h = (λ_ Y).hom ≫ h ≫ c := by
  rw [← leftUnitor_naturality, ← whisker_exchange_assoc, ← leftUnitor_naturality_assoc,
    whiskerRight_id, unitors_equal]
  simp

/-- **The scalars `End (𝟙_ C)` of a monoidal category form a commutative monoid.** -/
instance endUnitCommMonoid : CommMonoid (End (𝟙_ C)) where
  __ := End.monoid
  mul_comm f g := congrArg End.of (endUnit_comm g.asHom f.asHom)

/-- **In a preadditive monoidal category the scalars form a commutative ring.** -/
instance endUnitCommRing [Preadditive C] : CommRing (End (𝟙_ C)) where
  __ := (inferInstance : Ring (End (𝟙_ C)))
  mul_comm f g := congrArg End.of (endUnit_comm g.asHom f.asHom)

end Scalars

section Pivotal

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [RightRigidCategory C]
  [PivotalCategory C]

open PivotalCategory


/-- The transported evaluation `X ⊗ Xᘁ ⟶ 𝟙`. -/
noncomputable def pivEv (X : C) : X ⊗ (X : C)ᘁ ⟶ 𝟙_ C :=
  ((pivotorApp X).hom ▷ (X : C)ᘁ) ≫ ε_ ((X : C)ᘁ) (((X : C)ᘁ : C)ᘁ)

/-- **Dinaturality of the transported evaluation**, from naturality of the pivotor. -/
theorem pivEv_dinat {X Y : C} (f : X ⟶ Y) :
    (X ◁ rightAdjointMate f) ≫ pivEv X = (f ▷ (Y : C)ᘁ) ≫ pivEv Y := by
  unfold pivEv
  rw [whisker_exchange_assoc,
    ← rightAdjointMate_comp_evaluation (rightAdjointMate f), ← Category.assoc,
    ← comp_whiskerRight, ← pivotor_naturality, comp_whiskerRight, Category.assoc]

omit [RightRigidCategory C] [PivotalCategory C] in
/-- **Snake for a transported evaluation**: pairing `g ▷ A ≫ ε` against the coevaluation of
`A ⊣ B` returns `g`. -/
theorem snake_transport {X A B : C} [ExactPairing A B] (g : X ⟶ B) :
    (X ◁ η_ A B) ≫ (α_ X A B).inv ≫ (((g ▷ A) ≫ ε_ A B) ▷ B) ≫ (λ_ B).hom
      = (ρ_ X).hom ≫ g := by
  calc _ = 𝟙 _ ⊗≫ (X ◁ η_ A B ≫ g ▷ (A ⊗ B)) ⊗≫ ε_ A B ▷ B ⊗≫ 𝟙 B := by monoidal
    _ = 𝟙 _ ⊗≫ (g ▷ 𝟙_ C ≫ B ◁ η_ A B) ⊗≫ ε_ A B ▷ B ⊗≫ 𝟙 B := by rw [whisker_exchange]
    _ = (ρ_ X).hom ≫ (g ⊗≫ (B ◁ η_ A B ⊗≫ ε_ A B ▷ B) ⊗≫ 𝟙 B) := by monoidal
    _ = _ := by rw [ExactPairing.coevaluation_evaluation'']; monoidal

/-- The snake identity for the transported evaluation: closing `pivEv X` against the coevaluation
of `Xᘁ ⊣ Xᘁᘁ` returns the pivotor. -/
theorem pivEv_snake (X : C) :
    (X ◁ η_ ((X : C)ᘁ) (((X : C)ᘁ : C)ᘁ)) ≫ (α_ _ _ _).inv
      ≫ (pivEv X ▷ (((X : C)ᘁ : C)ᘁ)) ≫ (λ_ _).hom
      = (ρ_ X).hom ≫ (pivotorApp X).hom :=
  snake_transport _

omit [PivotalCategory C] in
/-- **The double-dual comparison against the evaluation.**  Under `tensorDoubleDualIso`, the
canonical evaluation of `(X ⊗ Y)ᘁ ⊣ (X ⊗ Y)ᘁᘁ` is the nested evaluation of the tensor pairing of
`Yᘁ ⊣ Yᘁᘁ` and `Xᘁ ⊣ Xᘁᘁ`, read through `(X ⊗ Y)ᘁ ≅ Yᘁ ⊗ Xᘁ`. -/
theorem tensorDoubleDualIso_inv_evaluation (X Y : C) :
    ((tensorDoubleDualIso X Y).inv ▷ ((X ⊗ Y : C)ᘁ))
        ≫ ε_ ((X ⊗ Y : C)ᘁ) (((X ⊗ Y : C)ᘁ : C)ᘁ)
      = (_ ◁ (tensorRightDualIso X Y).hom)
        ≫ @ExactPairing.evaluation C _ _ ((Y : C)ᘁ ⊗ (X : C)ᘁ)
            ((((X : C)ᘁ : C)ᘁ) ⊗ (((Y : C)ᘁ : C)ᘁ))
            (tensorExactPairing ((Y : C)ᘁ) (((Y : C)ᘁ : C)ᘁ) ((X : C)ᘁ) (((X : C)ᘁ : C)ᘁ)) := by
  simp only [tensorDoubleDualIso, Iso.trans_inv, rightDualMapIso_inv, comp_whiskerRight,
    Category.assoc]
  rw [rightAdjointMate_comp_evaluation, ← whisker_exchange_assoc]
  congr 1
  exact rightDualIso_hom_evaluation
    (tensorExactPairing ((Y : C)ᘁ) (((Y : C)ᘁ : C)ᘁ) ((X : C)ᘁ) (((X : C)ᘁ : C)ᘁ))
    (HasRightDual.exact (X := (Y : C)ᘁ ⊗ (X : C)ᘁ))

/-- **The transported evaluation is monoidal**: on `X ⊗ Y` it is the nested evaluation, `Y`'s
inside `X`'s, read through `(X ⊗ Y)ᘁ ≅ Yᘁ ⊗ Xᘁ`.  This is where `pivotor_tensor` is used. -/
theorem pivEv_tensor (X Y : C) :
    pivEv (X ⊗ Y) = ((X ⊗ Y) ◁ (tensorRightDualIso X Y).hom)
      ≫ (𝟙 _ ⊗≫ X ◁ pivEv Y ▷ (X : C)ᘁ ⊗≫ pivEv X) := by
  have h := pivotorApp_tensor X Y
  rw [← Iso.eq_comp_inv] at h
  have hev := tensorDoubleDualIso_inv_evaluation X Y
  unfold pivEv
  rw [h, comp_whiskerRight, Category.assoc, hev, ← whisker_exchange_assoc]
  congr 1
  show _ ≫ (𝟙 _ ⊗≫ (HasRightDual.rightDual (HasRightDual.rightDual X)) ◁ ε_ ((Y : C)ᘁ) (HasRightDual.rightDual (HasRightDual.rightDual Y)) ▷ (X : C)ᘁ
      ⊗≫ ε_ ((X : C)ᘁ) (HasRightDual.rightDual (HasRightDual.rightDual X))) = _
  calc _ = 𝟙 _ ⊗≫ X ◁ ((pivotorApp Y).hom ▷ (Y : C)ᘁ) ▷ (X : C)ᘁ
          ⊗≫ ((pivotorApp X).hom ▷ (((HasRightDual.rightDual (HasRightDual.rightDual Y)) ⊗ (Y : C)ᘁ) ⊗ (X : C)ᘁ)
            ≫ (HasRightDual.rightDual (HasRightDual.rightDual X)) ◁ (ε_ ((Y : C)ᘁ) (HasRightDual.rightDual (HasRightDual.rightDual Y)) ▷ (X : C)ᘁ))
          ⊗≫ ε_ ((X : C)ᘁ) (HasRightDual.rightDual (HasRightDual.rightDual X)) := by
        rw [tensorHom_def']; monoidal
    _ = 𝟙 _ ⊗≫ X ◁ ((pivotorApp Y).hom ▷ (Y : C)ᘁ) ▷ (X : C)ᘁ
          ⊗≫ (X ◁ (ε_ ((Y : C)ᘁ) (HasRightDual.rightDual (HasRightDual.rightDual Y)) ▷ (X : C)ᘁ)
            ≫ (pivotorApp X).hom ▷ (𝟙_ C ⊗ (X : C)ᘁ))
          ⊗≫ ε_ ((X : C)ᘁ) (HasRightDual.rightDual (HasRightDual.rightDual X)) := by
        rw [whisker_exchange]
    _ = _ := by monoidal

/-- The rigid dual of the unit — named, because `(𝟙_ C)ᘁ` written directly elaborates through
Mathlib's `hasRightDualUnit` (priority 1000) rather than `RightRigidCategory.rightDual` (priority
100), and the two are not definitionally equal. -/
abbrev unitDual (C : Type u) [Category.{v} C] [MonoidalCategory C] [RightRigidCategory C] : C :=
  @HasRightDual.rightDual C _ _ (𝟙_ C) (RightRigidCategory.rightDual (𝟙_ C))

/-- The canonical map `𝟙 ⟶ 𝟙ᘁ` (rigid dual), the coevaluation of the unit followed by a unitor. -/
noncomputable def unitCoev : 𝟙_ C ⟶ unitDual C :=
  η_ (𝟙_ C) (unitDual C) ≫ (λ_ _).hom

omit [PivotalCategory C] in
/-- The unit's snake, in the form used below. -/
theorem unitCoev_evaluation :
    (unitCoev (C := C) ▷ 𝟙_ C) ≫ ε_ (𝟙_ C) (unitDual C) = (λ_ (𝟙_ C)).hom := by
  unfold unitCoev
  calc _ = (η_ (𝟙_ C) (unitDual C) ▷ 𝟙_ C) ≫ (α_ _ _ _).hom
          ≫ (𝟙_ C ◁ ε_ (𝟙_ C) (unitDual C)) ≫ (λ_ _).hom := by monoidal
    _ = _ := by rw [ExactPairing.evaluation_coevaluation_assoc]; monoidal

omit [PivotalCategory C] in
/-- **The mate of a left unitor**, read through `(𝟙 ⊗ Z)ᘁ ≅ Zᘁ ⊗ 𝟙ᘁ`. -/
theorem rightAdjointMate_leftUnitor (Z : C) :
    rightAdjointMate (λ_ Z).hom ≫ (tensorRightDualIso (𝟙_ C) Z).hom
      = (ρ_ _).inv ≫ (_ ◁ unitCoev) := by
  letI := tensorExactPairing (𝟙_ C) (unitDual C) Z (HasRightDual.rightDual Z)
  apply whiskerRight_evaluation_injective (Y' := 𝟙_ C ⊗ Z)
  simp only []
  rw [comp_whiskerRight, Category.assoc]
  erw [rightDualIso_hom_evaluation (HasRightDual.exact (X := 𝟙_ C ⊗ Z))
    (tensorExactPairing (𝟙_ C) (unitDual C) Z (HasRightDual.rightDual Z))]
  rw [rightAdjointMate_comp_evaluation]
  show _ = _ ≫ (𝟙 _ ⊗≫ (HasRightDual.rightDual Z) ◁ ε_ (𝟙_ C) (unitDual C) ▷ Z ⊗≫ ε_ Z (HasRightDual.rightDual Z))
  calc _ = 𝟙 _ ⊗≫ (HasRightDual.rightDual Z) ◁ (λ_ (𝟙_ C)).hom ▷ Z ⊗≫ ε_ Z (HasRightDual.rightDual Z) := by monoidal
    _ = 𝟙 _ ⊗≫ (HasRightDual.rightDual Z) ◁ ((unitCoev ▷ 𝟙_ C) ≫ ε_ (𝟙_ C) (unitDual C)) ▷ Z
          ⊗≫ ε_ Z (HasRightDual.rightDual Z) := by rw [unitCoev_evaluation]
    _ = _ := by monoidal

omit [PivotalCategory C] in
/-- **The mate of an evaluation is the coevaluation**, read through `(Xᘁ ⊗ X)ᘁ ≅ Xᘁ ⊗ Xᘁᘁ`. -/
theorem rightAdjointMate_evaluation (X : C) :
    unitCoev ≫ @rightAdjointMate C _ _ ((X : C)ᘁ ⊗ X) (𝟙_ C) _ (RightRigidCategory.rightDual _)
        (ε_ X (X : C)ᘁ) ≫ (tensorRightDualIso ((X : C)ᘁ) X).hom
      = η_ ((X : C)ᘁ) (HasRightDual.rightDual (HasRightDual.rightDual X)) := by
  letI := tensorExactPairing ((X : C)ᘁ) (HasRightDual.rightDual (HasRightDual.rightDual X))
    X (X : C)ᘁ
  apply whiskerRight_evaluation_injective (Y' := (X : C)ᘁ ⊗ X)
  simp only [comp_whiskerRight, Category.assoc]
  erw [rightDualIso_hom_evaluation (HasRightDual.exact (X := (X : C)ᘁ ⊗ X))
    (tensorExactPairing ((X : C)ᘁ) (HasRightDual.rightDual (HasRightDual.rightDual X))
      X (X : C)ᘁ)]
  rw [@rightAdjointMate_comp_evaluation C _ _ _ _ _ (RightRigidCategory.rightDual (𝟙_ C))
    (ε_ X (X : C)ᘁ), ← whisker_exchange_assoc, unitCoev_evaluation, leftUnitor_naturality]
  show _ = _ ≫ (𝟙 _ ⊗≫ (HasRightDual.rightDual X) ◁ ε_ ((HasRightDual.rightDual X)) (HasRightDual.rightDual (HasRightDual.rightDual X))
    ▷ X ⊗≫ ε_ X (HasRightDual.rightDual X))
  calc _ = 𝟙 _ ⊗≫ (η_ ((HasRightDual.rightDual X)) (HasRightDual.rightDual (HasRightDual.rightDual X)) ▷ (HasRightDual.rightDual X)
          ⊗≫ (HasRightDual.rightDual X) ◁ ε_ ((HasRightDual.rightDual X)) (HasRightDual.rightDual (HasRightDual.rightDual X))) ▷ X
          ⊗≫ ε_ X (HasRightDual.rightDual X) := by
        rw [ExactPairing.evaluation_coevaluation'']; monoidal
    _ = _ := by monoidal

/-- The scalar the unit's transported evaluation produces. -/
noncomputable def pivScalar : 𝟙_ C ⟶ 𝟙_ C :=
  (ρ_ (𝟙_ C)).inv ≫ (𝟙_ C ◁ unitCoev) ≫ pivEv (𝟙_ C)

/-- Naturality against `λ_ Z` together with monoidality at `(𝟙, Z)`: the scalar is absorbed. -/
theorem pivEv_comp_pivScalar (Z : C) : pivEv Z ≫ pivScalar = pivEv Z := by
  have hd := pivEv_dinat (λ_ Z).hom
  rw [pivEv_tensor, ← MonoidalCategory.whiskerLeft_comp_assoc, rightAdjointMate_leftUnitor] at hd
  rw [← cancel_epi ((λ_ Z).hom ▷ (HasRightDual.rightDual Z)), ← hd]
  unfold pivScalar
  calc _ = 𝟙 _ ⊗≫ (((𝟙_ C ◁ pivEv Z) ▷ 𝟙_ C) ≫ (𝟙_ C ⊗ 𝟙_ C) ◁ unitCoev)
          ⊗≫ pivEv (𝟙_ C) := by monoidal
    _ = 𝟙 _ ⊗≫ ((𝟙_ C ⊗ (Z ⊗ HasRightDual.rightDual Z)) ◁ unitCoev
          ≫ (𝟙_ C ◁ pivEv Z) ▷ unitDual C) ⊗≫ pivEv (𝟙_ C) := by rw [whisker_exchange]
    _ = _ := by monoidal

/-- **The pivotor is normalised on the unit**: the scalar is `1`.  Snake at `𝟙`, then the
absorption above, then cancel the pivotor. -/
theorem pivScalar_eq_id : (pivScalar : 𝟙_ C ⟶ 𝟙_ C) = 𝟙 _ := by
  have hs := pivEv_snake (𝟙_ C)
  have ha := pivEv_comp_pivScalar (𝟙_ C)
  have key : (ρ_ (𝟙_ C)).hom ≫ (pivotorApp (𝟙_ C)).hom
      = ((ρ_ (𝟙_ C)).hom ≫ (pivotorApp (𝟙_ C)).hom) ≫ (pivotorApp (𝟙_ C)).inv ≫ pivScalar
          ≫ (pivotorApp (𝟙_ C)).hom := by
    conv_lhs => rw [← hs, ← ha, comp_whiskerRight]
    rw [← hs]
    simp only [Category.assoc]
    congr 3
    have hw := whiskerRight_scalar_leftUnitor pivScalar (pivotorApp (𝟙_ C)).inv
    rw [← reassoc_of% hw]
    simp
  simp only [Category.assoc, Iso.hom_inv_id_assoc, cancel_epi] at key
  exact (cancel_mono (pivotorApp (𝟙_ C)).hom).mp (key.symm.trans (Category.id_comp _).symm)

/-- **The pivotor carries the evaluation of `X` to that of `Xᘁᘁ`**:
`(a_{Xᘁ} ⊗ a_X) ≫ ε_{Xᘁᘁ} = ε_X`, written with the transported evaluation of `Xᘁ`. -/
theorem whiskerLeft_pivotor_pivEv (X : C) :
    ((HasRightDual.rightDual X) ◁ (pivotorApp X).hom) ≫ pivEv (HasRightDual.rightDual X)
      = ε_ X (HasRightDual.rightDual X) := by
  have hd := pivEv_dinat (ε_ X (HasRightDual.rightDual X))
  rw [pivEv_tensor, ← MonoidalCategory.whiskerLeft_comp_assoc] at hd
  have hu := congrArg (fun t => (ρ_ _).inv ≫ (_ ◁ unitCoev) ≫ t) hd
  (try simp only [] at hu)
  rw [← MonoidalCategory.whiskerLeft_comp_assoc,
    rightAdjointMate_evaluation] at hu
  have hr : (ρ_ ((HasRightDual.rightDual X) ⊗ X)).inv
        ≫ ((HasRightDual.rightDual X) ⊗ X) ◁ unitCoev
        ≫ (ε_ X (HasRightDual.rightDual X) ▷ unitDual C) ≫ pivEv (𝟙_ C)
      = ε_ X (HasRightDual.rightDual X) ≫ pivScalar := by
    unfold pivScalar
    rw [whisker_exchange_assoc, ← rightUnitor_inv_naturality_assoc]
  rw [hr, pivScalar_eq_id, Category.comp_id] at hu
  rw [← hu]
  have hs := pivEv_snake X
  calc _ = (HasRightDual.rightDual X) ◁ ((ρ_ X).inv ≫ ((ρ_ X).hom ≫ (pivotorApp X).hom))
        ≫ pivEv (HasRightDual.rightDual X) := by simp
    _ = _ := by rw [← hs]; monoidal

/-- **The pivotor is compatible with duality**: `a_{Xᘁ} ≫ (a_X)ᘁ = 𝟙`.  Derived from the
monoidality field `pivotor_tensor` alone (EGNO, *Tensor Categories*, §4.7; the monoidal natural
isomorphism `𝟭 ≅ ᘁᘁ` respects duals). -/
theorem pivotor_rightDual_comp (X : C) :
    (pivotorApp (HasRightDual.rightDual X)).hom ≫ rightAdjointMate (pivotorApp X).hom
      = 𝟙 _ := by
  apply whiskerRight_evaluation_injective (Y' := X)
  have h := whiskerLeft_pivotor_pivEv X
  unfold pivEv at h
  rw [whisker_exchange_assoc, ← rightAdjointMate_comp_evaluation] at h
  simp only [comp_whiskerRight, Category.assoc, id_whiskerRight, Category.id_comp]
  exact h

/-- The same, solved for the pivotor of the dual: `a_{Xᘁ} = (a_X⁻¹)ᘁ`. -/
theorem pivotor_rightDual (X : C) :
    (pivotorApp (HasRightDual.rightDual X)).hom = rightAdjointMate (pivotorApp X).inv := by
  have h1 : rightAdjointMate (pivotorApp X).hom ≫ rightAdjointMate (pivotorApp X).inv = 𝟙 _ := by
    rw [← comp_rightAdjointMate, Iso.inv_hom_id, rightAdjointMate_id]
  rw [← Category.comp_id (pivotorApp _).hom, ← h1, ← Category.assoc, pivotor_rightDual_comp,
    Category.id_comp]

/-! ### Quantum traces and the left/right swap -/

/-- **The right quantum trace** of `f : X ⟶ X` in a pivotal category: open with the coevaluation
of `X ⊣ Xᘁ`, apply `f`, cross to the double dual with the pivotor, close with the evaluation of
`Xᘁ ⊣ Xᘁᘁ`.  A scalar in the commutative monoid `End (𝟙_ C)`. -/
noncomputable def qTrRight {X : C} (f : X ⟶ X) : 𝟙_ C ⟶ 𝟙_ C :=
  η_ X (HasRightDual.rightDual X) ≫ ((f ≫ (pivotorApp X).hom) ▷ (HasRightDual.rightDual X))
    ≫ ε_ (HasRightDual.rightDual X) (HasRightDual.rightDual (HasRightDual.rightDual X))

/-- **The left quantum trace**: the mirror image, through the inverse pivotor. -/
noncomputable def qTrLeft {X : C} (f : X ⟶ X) : 𝟙_ C ⟶ 𝟙_ C :=
  η_ (HasRightDual.rightDual X) (HasRightDual.rightDual (HasRightDual.rightDual X))
    ≫ ((HasRightDual.rightDual X) ◁ ((pivotorApp X).inv ≫ f)) ≫ ε_ X (HasRightDual.rightDual X)

/-- **Left/right swap for traces**: the right trace of the mate is the left trace. -/
theorem qTrRight_rightAdjointMate {X : C} (f : X ⟶ X) :
    qTrRight (rightAdjointMate f) = qTrLeft f := by
  unfold qTrRight qTrLeft
  rw [pivotor_rightDual, ← comp_rightAdjointMate, rightAdjointMate_comp_evaluation]

/-- **Left/right swap for traces**, the other way: the left trace of the mate is the right trace. -/
theorem qTrLeft_rightAdjointMate {X : C} (f : X ⟶ X) :
    qTrLeft (rightAdjointMate f) = qTrRight f := by
  unfold qTrRight qTrLeft
  have h : (pivotorApp (HasRightDual.rightDual X)).inv = rightAdjointMate (pivotorApp X).hom := by
    rw [← cancel_epi (pivotorApp (HasRightDual.rightDual X)).hom, Iso.hom_inv_id,
      pivotor_rightDual_comp]
  rw [h, ← comp_rightAdjointMate, coevaluation_comp_rightAdjointMate_assoc]

end Pivotal

end MathlibExt
