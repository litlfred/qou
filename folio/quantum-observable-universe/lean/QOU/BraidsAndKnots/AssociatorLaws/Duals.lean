import QOU.BraidsAndKnots.AssociatorLaws.ExactPairing
import QOU.BraidsAndKnots.AssociatorLaws.Nilpotent

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Duals in the deformed category

Bean `qou-tnz5`. Let `Deformed F` be the braided category that an associator makes out of an
additive symmetric monoidal category `C` with an infinitesimal braiding (`Hexagon.lean`). If `Φ`
differs from the identity only by morphisms of a nilpotent tensor ideal (`AdmFamily.Unipotent`),
every pair of dual objects of `C` is a pair of dual objects of `Deformed F` (`dualPairing`). So if
`C` is rigid, then so is `Deformed F` (`rigid`).

The unit and counit of `C` are kept. With the new associativity their zigzags are no longer the
identity, but they are the identity plus an element of the ideal, hence invertible, and
`ExactPairing.lean` corrects the counit.

Base ring (§7c): none; `C` is an additive category. Sorry-free.

-- Ref: [drinfeld1990] Leningrad Math. J. 1 (1990) 1419–1457, §1 (antipode of a quasi-Hopf algebra)
-- Ref: [kassel1995] Quantum Groups, Ch. XX
-/

universe v u

namespace QOU.KZ.AssociatorLaws

open CategoryTheory MonoidalCategory

variable {C : Type u} [Category.{v} C] [Preadditive C] [MonoidalCategory C]

/-- The identity plus an element of a nilpotent tensor ideal is an isomorphism. -/
theorem NilIdeal.isIso (N : NilIdeal C) {X : C} (f : X ⟶ X) (h : f - 𝟙 X ∈ N.J X X) : IsIso f := by
  have hu : IsUnit (End.of f) := by
    have := (N.nil h).isUnit_one_add
    rwa [show (1 : End X) + End.of (f - 𝟙 X) = End.of f from End.ext (add_sub_cancel (𝟙 X) f)] at this
  exact (isUnit_iff_isIso (End.of f)).1 hu

/-- The unit of a dual pair, as a morphism of `C`. -/
def unitC (X Y : C) [ExactPairing X Y] : 𝟙_ C ⟶ X ⊗ Y := η_ X Y

/-- The counit of a dual pair, as a morphism of `C`. -/
def counitC (X Y : C) [ExactPairing X Y] : Y ⊗ X ⟶ 𝟙_ C := ε_ X Y

/-- The endomorphisms of `X` in a nilpotent tensor ideal, as an ideal of `End X`. -/
def NilIdeal.ideal (N : NilIdeal C) (X : C) : Ideal (End X) where
  carrier := {f | f.asHom ∈ N.J X X}
  add_mem' := (N.J X X).add_mem
  zero_mem' := (N.J X X).zero_mem
  smul_mem' g _ h := N.comp_right g.asHom h

instance NilIdeal.ideal_isTwoSided (N : NilIdeal C) (X : C) : (N.ideal X).IsTwoSided where
  mul_mem_of_left g h := N.comp_left g.asHom h

variable [MonoidalPreadditive C] [SymmetricCategory C] {Ψ : CatAssociator C} {I : InfBraiding C}

/-- If `f` kills `A` and `B`, it carries `Φ(A, B)` to `1`. -/
theorem AssociatorOn.map_Φ_eq_one {𝒞 : RingClass} (Ψ : AssociatorOn 𝒞) {X Y : 𝒞.Obj}
    (f : 𝒞.carrier X →+* 𝒞.carrier Y) (hf : 𝒞.Hom f) (A B : 𝒞.carrier X) (hA : Ψ.Adm A)
    (hB : Ψ.Adm B) (h0 : Ψ.Adm (0 : 𝒞.carrier Y)) (fA : f A = 0) (fB : f B = 0) :
    f (Ψ.Φ A B hA hB) = 1 := by
  rw [Ψ.map_Φ f hf A B hA hB (fA ▸ h0) (fB ▸ h0), Ψ.Φ_congr fA fB _ _ h0 h0]
  exact Ψ.zero_left 0 h0 h0

/-- `Φ` is the identity up to morphisms of the nilpotent tensor ideal `N`. -/
def AdmFamily.Unipotent (F : AdmFamily Ψ I) (N : NilIdeal C) : Prop :=
  ∀ {X : C} (A B : End X) (hA : A ∈ F.S X) (hB : B ∈ F.S X),
    (F.Φ A B hA hB).asHom - 𝟙 X ∈ N.J X X

variable (F : AdmFamily Ψ I) {N : NilIdeal C}

/-- The first zigzag of a dual pair of `C` is the identity modulo the ideal in `Deformed F`. -/
theorem zigX_sub_mem (hF : F.Unipotent N) (X Y : C) [ExactPairing X Y] :
    (show X ⟶ X from zigX (D := Deformed F) (X := X) (Y := Y) (unitC X Y) (counitC X Y)) - 𝟙 X ∈
      N.J X X := by
  let p : X ⟶ (X ⊗ Y) ⊗ X := (λ_ X).inv ≫ unitC X Y ▷ X
  let s : (X ⊗ Y) ⊗ X ⟶ X := (α_ X Y X).hom ≫ X ◁ counitC X Y ≫ (ρ_ X).hom
  let P : (X ⊗ Y) ⊗ X ⟶ (X ⊗ Y) ⊗ X := (F.Φiso X Y X).hom
  have h1 : p ≫ s = 𝟙 X := by simp [p, s, unitC, counitC]
  let z : X ⟶ X := zigX (D := Deformed F) (X := X) (Y := Y) (unitC X Y) (counitC X Y)
  have h2 : z = p ≫ P ≫ s := by
    change (λ_ X).inv ≫ unitC X Y ▷ X ≫ (P ≫ (α_ X Y X).hom) ≫ X ◁ counitC X Y ≫ (ρ_ X).hom = _
    simp only [p, s, Category.assoc]
  have h3 : p ≫ P ≫ s - 𝟙 X = p ≫ (P - 𝟙 _) ≫ s := by
    rw [Preadditive.sub_comp, Preadditive.comp_sub, Category.id_comp, h1]
  change z - 𝟙 X ∈ N.J X X
  rw [h2, h3]
  exact N.comp_left p (N.comp_right s (hF _ _ (F.t12_mem X Y X) (F.t23_mem X Y X)))

/-- The first zigzag of a dual pair of `C` is invertible in `Deformed F`. -/
theorem isIso_zigX (hF : F.Unipotent N) (X Y : C) [ExactPairing X Y] :
    IsIso (zigX (D := Deformed F) (X := X) (Y := Y) (unitC X Y) (counitC X Y)) :=
  N.isIso (X := X) _ (zigX_sub_mem F hF X Y)

/-- The second zigzag of a dual pair of `C` is invertible in `Deformed F`. -/
theorem isIso_zigY (hF : F.Unipotent N) (X Y : C) [ExactPairing X Y] :
    IsIso (zigY (D := Deformed F) (X := X) (Y := Y) (unitC X Y) (counitC X Y)) := by
  refine N.isIso (X := Y) _ ?_
  let p : Y ⟶ (Y ⊗ X) ⊗ Y := (ρ_ Y).inv ≫ Y ◁ unitC X Y ≫ (α_ Y X Y).inv
  let s : (Y ⊗ X) ⊗ Y ⟶ Y := counitC X Y ▷ Y ≫ (λ_ Y).hom
  let P : (Y ⊗ X) ⊗ Y ⟶ (Y ⊗ X) ⊗ Y := (F.Φiso Y X Y).inv
  have h1 : p ≫ s = 𝟙 Y := by simp [p, s, unitC, counitC]
  let z : Y ⟶ Y := zigY (D := Deformed F) (X := X) (Y := Y) (unitC X Y) (counitC X Y)
  have h2 : z = p ≫ P ≫ s := by
    change (ρ_ Y).inv ≫ Y ◁ unitC X Y ≫ ((α_ Y X Y).inv ≫ P) ≫ counitC X Y ▷ Y ≫ (λ_ Y).hom = _
    simp only [p, s, Category.assoc]
  have h3 : p ≫ P ≫ s - 𝟙 Y = p ≫ (P - 𝟙 _) ≫ s := by
    rw [Preadditive.sub_comp, Preadditive.comp_sub, Category.id_comp, h1]
  change z - 𝟙 Y ∈ N.J Y Y
  rw [h2, h3]
  exact N.comp_left p (N.comp_right s (hF _ _ (F.t23_mem Y X Y) (F.t12_mem Y X Y)))

/-- **Dual objects of `C` are dual in the deformed category.** -/
noncomputable def dualPairing (hF : F.Unipotent N) (X Y : C) [ExactPairing X Y] :
    @ExactPairing (Deformed F) _ _ X Y :=
  haveI := isIso_zigX F hF X Y
  haveI := isIso_zigY F hF X Y
  exactPairingOfIso (D := Deformed F) (X := X) (Y := Y) (unitC X Y) (counitC X Y)

/-- The corrected counit of `dualPairing` is the counit of `C` modulo the ideal. -/
theorem dualPairing_evaluation_sub_mem (hF : F.Unipotent N) (X Y : C) [ExactPairing X Y] :
    (show Y ⊗ X ⟶ 𝟙_ C from (dualPairing F hF X Y).evaluation') - counitC X Y ∈ N.J _ _ := by
  haveI := isIso_zigX F hF X Y
  let z : X ⟶ X := zigX (D := Deformed F) (X := X) (Y := Y) (unitC X Y) (counitC X Y)
  let w : X ⟶ X := inv (zigX (D := Deformed F) (X := X) (Y := Y) (unitC X Y) (counitC X Y))
  have hw : w ≫ z = 𝟙 X := IsIso.inv_hom_id (C := Deformed F) _
  have h1 : w - 𝟙 X ∈ N.J X X := by
    have : w - 𝟙 X = w ≫ (-(z - 𝟙 X)) := by
      rw [Preadditive.comp_neg, Preadditive.comp_sub, hw, Category.comp_id, neg_sub]
    rw [this]
    exact N.comp_left w (neg_mem (zigX_sub_mem F hF X Y))
  have h2 : (Y ◁ w ≫ ε_ X Y - ε_ X Y : Y ⊗ X ⟶ 𝟙_ C) = Y ◁ (w - 𝟙 X) ≫ ε_ X Y := by
    have e : Y ◁ (w - 𝟙 X) = Y ◁ w - 𝟙 _ := by
      rw [eq_sub_iff_add_eq, ← MonoidalCategory.whiskerLeft_id, ← MonoidalPreadditive.whiskerLeft_add,
        sub_add_cancel]
    rw [e, Preadditive.sub_comp, Category.id_comp]
  change (Y ◁ w ≫ ε_ X Y - ε_ X Y : Y ⊗ X ⟶ 𝟙_ C) ∈ _
  rw [h2]
  exact N.comp_right _ (N.whisker_left Y h1)

/-- **The deformation of a rigid category is rigid.** -/
noncomputable def rigid (hF : F.Unipotent N) [RigidCategory C] : RigidCategory (Deformed F) where
  rightDual X :=
    let Z : C := X
    let W : C := HasRightDual.rightDual Z
    @HasRightDual.mk (Deformed F) _ _ Z W (dualPairing F hF Z W)
  leftDual X :=
    let Z : C := X
    let W : C := HasLeftDual.leftDual Z
    @HasLeftDual.mk (Deformed F) _ _ Z W (dualPairing F hF W Z)

end QOU.KZ.AssociatorLaws
