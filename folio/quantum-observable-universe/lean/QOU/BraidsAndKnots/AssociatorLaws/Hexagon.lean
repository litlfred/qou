import QOU.BraidsAndKnots.AssociatorLaws.BraidedCategory

/-!
# An associator deforms a symmetric monoidal category into a braided one

Bean `qou-tnz5`. Let `C` be an additive symmetric monoidal category with an infinitesimal braiding
`t`, and `Ψ` an associator on its endomorphism rings (`CatAssociator`). The category `Deformed F`
has the objects, morphisms, tensor product and unit of `C`, associativity `Φ(t₁₂, t₂₃)` followed by
that of `C`, and braiding `e(−t)` followed by the symmetry of `C`. The file proves both hexagons
(`hexagon_forward`, `hexagon_reverse`) and concludes that `Deformed F` is a monoidal and a braided
category.

A permutation of the three factors permutes `t₁₂`, `t₂₃`, `t₁₃` (`rot_t12`, …, `back_t23`), so every
map in a hexagon can be moved to `End ((X ⊗ Y) ⊗ Z)`, where the hexagon is the hexagon law of `Ψ`.

This is Drinfeld's theorem, in Cartier's formulation with infinitesimal symmetric categories, for an
arbitrary additive category. No base ring, module or matrix occurs.

Base ring (§7c): none; `C` is an additive category. Sorry-free.

-- Ref: [drinfeld1990] Leningrad Math. J. 1 (1990) 1419–1457, §2
-- Ref: [kassel1995] Quantum Groups, Ch. XX
-/

universe v u

namespace QOU.KZ.AssociatorLaws

open CategoryTheory MonoidalCategory

variable {C : Type u} [Category.{v} C] [Preadditive C] [MonoidalCategory C]
  [MonoidalPreadditive C] [SymmetricCategory C]

section Residues

variable (I : InfBraiding C) (X Y Z : C)

omit [Preadditive C] [MonoidalCategory C] [MonoidalPreadditive C] [SymmetricCategory C] in
/-- `f = conj i g` says that `i` intertwines `f` and `g`. -/
theorem conj_eq_iff {P Q : C} (i : P ≅ Q) (f : End P) (g : End Q) :
    f = conj i g ↔ f.asHom ≫ i.hom = i.hom ≫ g.asHom := by
  have h : f = conj i g ↔ f.asHom = i.hom ≫ g.asHom ≫ i.inv := ⟨congrArg End.asHom, End.ext⟩
  rw [h, ← Category.assoc, Iso.eq_comp_inv]

/-- Exchanging `X` and `Y` fixes `t₁₂`. -/
theorem symm_right : I.t12 X Y Z = conj (whiskerRightIso (β_ X Y) Z) (I.t12 Y X Z) := by
  change whiskerRightHom _ Z (I.t X Y) = conj _ (whiskerRightHom _ Z (I.t Y X))
  rw [← conj_whiskerRight, I.symm]

omit [MonoidalPreadditive C] in
/-- Exchanging `X` and `Y` carries `t₂₃` to `t₁₃`. -/
theorem swap_t23 : I.t13 X Y Z = conj (whiskerRightIso (β_ X Y) Z) (I.t23 Y X Z) := by
  rw [InfBraiding.t23, conj_conj]; rfl

omit [MonoidalPreadditive C] in
/-- Moving `X` past `Y ⊗ Z` carries `t₁₂` to `t₂₃`. -/
theorem rot_t12 : I.t23 X Y Z = conj (α_ X Y Z ≪≫ β_ X (Y ⊗ Z)) (I.t12 Y Z X) := by
  rw [InfBraiding.t23, ← conj_conj]
  congr 1
  exact (conj_eq_iff _ _ _).2 (BraidedCategory.braiding_naturality_right X (I.t Y Z).asHom)

omit [MonoidalPreadditive C] in
/-- Moving `X` past `Y ⊗ Z` carries `t₂₃` to `t₁₃`. -/
theorem rot_t23 : I.t13 X Y Z = conj (α_ X Y Z ≪≫ β_ X (Y ⊗ Z)) (I.t23 Y Z X) := by
  have h : I.t13 X Y Z =
      conj (whiskerRightIso (β_ X Y) Z ≪≫ α_ Y X Z ≪≫ whiskerLeftIso Y (β_ X Z))
        (End.of (Y ◁ (I.t Z X).asHom)) := by
    rw [InfBraiding.t13, ← I.symm X Z]
    simp [conj]
  rw [h, InfBraiding.t23, conj_conj, ← BraidedCategory.hexagon_forward_iso]
  congr 1
  ext; simp

/-- `(X ⊗ Y) ⊗ Z ≅ (X ⊗ Z) ⊗ Y`. -/
def swap23 : (X ⊗ Y) ⊗ Z ≅ (X ⊗ Z) ⊗ Y :=
  α_ X Y Z ≪≫ whiskerLeftIso X (β_ Y Z) ≪≫ (α_ X Z Y).symm

omit [MonoidalPreadditive C] in
/-- Exchanging `Y` and `Z` carries `t₁₂` to `t₁₃`. -/
theorem swap23_t12 : I.t13 X Y Z = conj (swap23 X Y Z) (I.t12 X Z Y) := I.t13_eq X Y Z

omit [MonoidalPreadditive C] in
/-- Exchanging `Y` and `Z` fixes `t₂₃`. -/
theorem swap23_t23 : I.t23 X Y Z = conj (swap23 X Y Z) (I.t23 X Z Y) := by
  rw [InfBraiding.t23, InfBraiding.t23, conj_conj, ← I.symm Y Z]
  simp [conj, swap23]

omit [MonoidalPreadditive C] in
/-- Moving `Z` past `X ⊗ Y` carries `t₂₃` to `t₁₂`. -/
theorem back_t23 : I.t12 X Y Z = conj (β_ (X ⊗ Y) Z ≪≫ (α_ Z X Y).symm) (I.t23 Z X Y) := by
  have h : conj (β_ (X ⊗ Y) Z) (End.of (Z ◁ (I.t X Y).asHom)) = I.t12 X Y Z :=
    ((conj_eq_iff _ _ _).2 (BraidedCategory.braiding_naturality_left (I.t X Y).asHom Z)).symm
  rw [← h, InfBraiding.t23, conj_conj]
  congr 1
  ext; simp

/-- Moving `Z` past `X ⊗ Y` carries `t₁₂` to `t₁₃`. -/
theorem back_t12 : I.t13 X Y Z = conj (β_ (X ⊗ Y) Z ≪≫ (α_ Z X Y).symm) (I.t12 Z X Y) := by
  rw [swap23_t12, symm_right, conj_conj]
  congr 1
  ext; simp [swap23]

end Residues

namespace AdmFamily

variable {Ψ : CatAssociator C} {I : InfBraiding C} (F : AdmFamily Ψ I) (X Y Z : C)

/-- `e(A)` as a morphism. -/
def E (Ψ : CatAssociator C) {P : C} (A : End P) : P ⟶ P := (Ψ.e (X := P) A : End P).asHom

omit [MonoidalCategory C] [MonoidalPreadditive C] [SymmetricCategory C] in
theorem conj_neg {P Q : C} (i : P ≅ Q) (A : End Q) : -conj i A = conj i (-A) := by
  refine (eq_neg_of_add_eq_zero_left ?_).symm
  rw [← conj_add, neg_add_cancel]
  refine End.ext ?_
  change i.hom ≫ (0 : Q ⟶ Q) ≫ i.inv = 0
  simp

/-- **The first hexagon** for the deformed associator and braiding. -/
theorem hexagon_forward :
    (F.assoc X Y Z).hom ≫ (braid F X (Y ⊗ Z)).hom ≫ (F.assoc Y Z X).hom =
      (braid F X Y).hom ▷ Z ≫ (F.assoc Y X Z).hom ≫ Y ◁ (braid F X Z).hom := by
  have m12 := F.t12_mem X Y Z
  have m23 := F.t23_mem X Y Z
  have m13 := F.t13_mem X Y Z
  let P : (X ⊗ Y) ⊗ Z ⟶ (X ⊗ Y) ⊗ Z := (F.Φ _ _ m12 m23).asHom
  let Q : (X ⊗ Y) ⊗ Z ⟶ (X ⊗ Y) ⊗ Z := (F.Φ _ _ m23 m13).asHom
  let R : (X ⊗ Y) ⊗ Z ⟶ (X ⊗ Y) ⊗ Z := (F.Φ _ _ m12 m13).asHom
  have key : P ≫ E Ψ (-(I.t12 X Y Z + I.t13 X Y Z)) ≫ Q =
      E Ψ (-I.t12 X Y Z) ≫ R ≫ E Ψ (-I.t13 X Y Z) :=
    congrArg End.asHom (F.hex1 X Y Z)
  have h1 : (α_ X Y Z).hom ≫ E Ψ (-I.t X (Y ⊗ Z)) =
      E Ψ (-(I.t12 X Y Z + I.t13 X Y Z)) ≫ (α_ X Y Z).hom :=
    slide_e (α_ X Y Z) _ _ (F.dom (neg_mem (F.t_mem _ _)))
      (F.dom (neg_mem (add_mem m12 m13))) (by rw [← I.t_right, conj_neg])
  have h2 : ((α_ X Y Z).hom ≫ (β_ X (Y ⊗ Z)).hom) ≫ (F.Φiso Y Z X).hom =
      Q ≫ (α_ X Y Z).hom ≫ (β_ X (Y ⊗ Z)).hom :=
    F.slide (α_ X Y Z ≪≫ β_ X (Y ⊗ Z)) (F.t12_mem _ _ _) (F.t23_mem _ _ _) m23 m13
      (rot_t12 I X Y Z) (rot_t23 I X Y Z)
  have h3 : E Ψ (-I.t X Y) ▷ Z = E Ψ (-I.t12 X Y Z) := by
    have := Ψ.map (X := X ⊗ Y) (Y := (X ⊗ Y) ⊗ Z) _ (.right (X ⊗ Y) Z) (-I.t X Y)
      (F.dom (neg_mem (F.t_mem _ _)))
    exact (congrArg End.asHom this).trans (congrArg (E Ψ) (map_neg (whiskerRightHom _ Z) (I.t X Y)))
  have h4 : (β_ X Y).hom ▷ Z ≫ (F.Φiso Y X Z).hom = R ≫ (β_ X Y).hom ▷ Z :=
    F.slide (whiskerRightIso (β_ X Y) Z) (F.t12_mem _ _ _) (F.t23_mem _ _ _) m12 m13
      (symm_right I X Y Z) (swap_t23 I X Y Z)
  have h5 : ((β_ X Y).hom ▷ Z ≫ (α_ Y X Z).hom) ≫ Y ◁ E Ψ (-I.t X Z) =
      E Ψ (-I.t13 X Y Z) ≫ (β_ X Y).hom ▷ Z ≫ (α_ Y X Z).hom := by
    have := Ψ.map (X := X ⊗ Z) (Y := Y ⊗ X ⊗ Z) _ (.left Y (X ⊗ Z)) (-I.t X Z)
      (F.dom (neg_mem (F.t_mem _ _)))
    have this : Y ◁ E Ψ (-I.t X Z) = E Ψ (-whiskerLeftHom Y _ (I.t X Z)) :=
      (congrArg End.asHom this).trans (congrArg (E Ψ) (map_neg (whiskerLeftHom Y _) (I.t X Z)))
    rw [this]
    exact slide_e (whiskerRightIso (β_ X Y) Z ≪≫ α_ Y X Z) _ _
      (F.dom (neg_mem (F.left_mem _ (F.t_mem _ _)))) (F.dom (neg_mem m13)) (by rw [← conj_neg]; rfl)
  change (P ≫ (α_ X Y Z).hom) ≫ (E Ψ (-I.t X (Y ⊗ Z)) ≫ (β_ X (Y ⊗ Z)).hom) ≫
      (F.Φiso Y Z X).hom ≫ (α_ Y Z X).hom =
    (E Ψ (-I.t X Y) ≫ (β_ X Y).hom) ▷ Z ≫ ((F.Φiso Y X Z).hom ≫ (α_ Y X Z).hom) ≫
      Y ◁ (E Ψ (-I.t X Z) ≫ (β_ X Z).hom)
  calc _ = P ≫ ((α_ X Y Z).hom ≫ E Ψ (-I.t X (Y ⊗ Z))) ≫ (β_ X (Y ⊗ Z)).hom ≫
        (F.Φiso Y Z X).hom ≫ (α_ Y Z X).hom := by simp only [Category.assoc]
    _ = P ≫ E Ψ (-(I.t12 X Y Z + I.t13 X Y Z)) ≫
        (((α_ X Y Z).hom ≫ (β_ X (Y ⊗ Z)).hom) ≫ (F.Φiso Y Z X).hom) ≫ (α_ Y Z X).hom := by
          rw [h1]; simp only [Category.assoc]
    _ = (P ≫ E Ψ (-(I.t12 X Y Z + I.t13 X Y Z)) ≫ Q) ≫
        (α_ X Y Z).hom ≫ (β_ X (Y ⊗ Z)).hom ≫ (α_ Y Z X).hom := by
          rw [h2]; simp only [Category.assoc]
    _ = E Ψ (-I.t12 X Y Z) ≫ R ≫ (E Ψ (-I.t13 X Y Z) ≫ (β_ X Y).hom ▷ Z ≫ (α_ Y X Z).hom) ≫
        Y ◁ (β_ X Z).hom := by
          rw [key, BraidedCategory.hexagon_forward]; simp only [Category.assoc]
    _ = E Ψ (-I.t12 X Y Z) ≫ (R ≫ (β_ X Y).hom ▷ Z) ≫ (α_ Y X Z).hom ≫
        Y ◁ E Ψ (-I.t X Z) ≫ Y ◁ (β_ X Z).hom := by
          rw [← h5]; simp only [Category.assoc]
    _ = _ := by
          rw [← h4, comp_whiskerRight, h3, MonoidalCategory.whiskerLeft_comp]
          simp only [Category.assoc]

/-- **The second hexagon** for the deformed associator and braiding. -/
theorem hexagon_reverse :
    (F.assoc X Y Z).inv ≫ (braid F (X ⊗ Y) Z).hom ≫ (F.assoc Z X Y).inv =
      X ◁ (braid F Y Z).hom ≫ (F.assoc X Z Y).inv ≫ (braid F X Z).hom ▷ Y := by
  have m12 := F.t12_mem X Y Z
  have m23 := F.t23_mem X Y Z
  have m13 := F.t13_mem X Y Z
  let P : (X ⊗ Y) ⊗ Z ⟶ (X ⊗ Y) ⊗ Z := (F.Φ _ _ m23 m12).asHom
  let Q : (X ⊗ Y) ⊗ Z ⟶ (X ⊗ Y) ⊗ Z := (F.Φ _ _ m12 m13).asHom
  let R : (X ⊗ Y) ⊗ Z ⟶ (X ⊗ Y) ⊗ Z := (F.Φ _ _ m23 m13).asHom
  have key : P ≫ E Ψ (-(I.t23 X Y Z + I.t13 X Y Z)) ≫ Q =
      E Ψ (-I.t23 X Y Z) ≫ R ≫ E Ψ (-I.t13 X Y Z) :=
    congrArg End.asHom (F.hex2 X Y Z)
  have h1 : E Ψ (-I.t (X ⊗ Y) Z) = E Ψ (-(I.t23 X Y Z + I.t13 X Y Z)) := by
    rw [I.t_left, add_comm]
  have h2 : ((β_ (X ⊗ Y) Z).hom ≫ (α_ Z X Y).inv) ≫ (F.Φiso Z X Y).inv =
      Q ≫ (β_ (X ⊗ Y) Z).hom ≫ (α_ Z X Y).inv :=
    F.slide (β_ (X ⊗ Y) Z ≪≫ (α_ Z X Y).symm) (F.t23_mem _ _ _) (F.t12_mem _ _ _) m12 m13
      (back_t23 I X Y Z) (back_t12 I X Y Z)
  have h3 : (α_ X Y Z).hom ≫ X ◁ E Ψ (-I.t Y Z) = E Ψ (-I.t23 X Y Z) ≫ (α_ X Y Z).hom := by
    have := Ψ.map (X := Y ⊗ Z) (Y := X ⊗ Y ⊗ Z) _ (.left X (Y ⊗ Z)) (-I.t Y Z)
      (F.dom (neg_mem (F.t_mem _ _)))
    have this : X ◁ E Ψ (-I.t Y Z) = E Ψ (-whiskerLeftHom X _ (I.t Y Z)) :=
      (congrArg End.asHom this).trans (congrArg (E Ψ) (map_neg (whiskerLeftHom X _) (I.t Y Z)))
    rw [this]
    exact slide_e (α_ X Y Z) _ _ (F.dom (neg_mem (F.left_mem _ (F.t_mem _ _))))
      (F.dom (neg_mem m23)) (by rw [← conj_neg]; rfl)
  have h4 : (swap23 X Y Z).hom ≫ (F.Φiso X Z Y).inv = R ≫ (swap23 X Y Z).hom :=
    F.slide (swap23 X Y Z) (F.t23_mem _ _ _) (F.t12_mem _ _ _) m23 m13
      (swap23_t23 I X Y Z) (swap23_t12 I X Y Z)
  have h5 : (swap23 X Y Z).hom ≫ E Ψ (-I.t X Z) ▷ Y =
      E Ψ (-I.t13 X Y Z) ≫ (swap23 X Y Z).hom := by
    have := Ψ.map (X := X ⊗ Z) (Y := (X ⊗ Z) ⊗ Y) _ (.right (X ⊗ Z) Y) (-I.t X Z)
      (F.dom (neg_mem (F.t_mem _ _)))
    have this : E Ψ (-I.t X Z) ▷ Y = E Ψ (-whiskerRightHom _ Y (I.t X Z)) :=
      (congrArg End.asHom this).trans (congrArg (E Ψ) (map_neg (whiskerRightHom _ Y) (I.t X Z)))
    rw [this]
    exact slide_e (swap23 X Y Z) _ _ (F.dom (neg_mem (F.right_mem _ (F.t_mem _ _))))
      (F.dom (neg_mem m13)) (by rw [← conj_neg, swap23_t12]; rfl)
  rw [← cancel_epi (α_ X Y Z).hom]
  change (α_ X Y Z).hom ≫ ((α_ X Y Z).inv ≫ P) ≫ (E Ψ (-I.t (X ⊗ Y) Z) ≫ (β_ (X ⊗ Y) Z).hom) ≫
      (α_ Z X Y).inv ≫ (F.Φiso Z X Y).inv =
    (α_ X Y Z).hom ≫ X ◁ (E Ψ (-I.t Y Z) ≫ (β_ Y Z).hom) ≫
      ((α_ X Z Y).inv ≫ (F.Φiso X Z Y).inv) ≫ (E Ψ (-I.t X Z) ≫ (β_ X Z).hom) ▷ Y
  calc _ = P ≫ E Ψ (-(I.t23 X Y Z + I.t13 X Y Z)) ≫
        ((β_ (X ⊗ Y) Z).hom ≫ (α_ Z X Y).inv) ≫ (F.Φiso Z X Y).inv := by
          rw [h1]; simp only [Category.assoc, Iso.hom_inv_id_assoc]
    _ = (P ≫ E Ψ (-(I.t23 X Y Z + I.t13 X Y Z)) ≫ Q) ≫
        (β_ (X ⊗ Y) Z).hom ≫ (α_ Z X Y).inv := by
          rw [h2]; simp only [Category.assoc]
    _ = E Ψ (-I.t23 X Y Z) ≫ R ≫ (E Ψ (-I.t13 X Y Z) ≫ (swap23 X Y Z).hom) ≫
        (β_ X Z).hom ▷ Y := by
          rw [key]
          simp [swap23]
    _ = E Ψ (-I.t23 X Y Z) ≫ (R ≫ (swap23 X Y Z).hom) ≫ E Ψ (-I.t X Z) ▷ Y ≫
        (β_ X Z).hom ▷ Y := by
          rw [← h5]; simp only [Category.assoc]
    _ = (E Ψ (-I.t23 X Y Z) ≫ (α_ X Y Z).hom) ≫ X ◁ (β_ Y Z).hom ≫ (α_ X Z Y).inv ≫
        (F.Φiso X Z Y).inv ≫ E Ψ (-I.t X Z) ▷ Y ≫ (β_ X Z).hom ▷ Y := by
          rw [← h4]; simp [swap23]
    _ = _ := by
          rw [← h3, comp_whiskerRight, MonoidalCategory.whiskerLeft_comp]
          simp only [Category.assoc]

/-- The deformed braiding is natural in its second object. -/
theorem braid_natural_right {Y Y' : C} (f : Y ⟶ Y') :
    X ◁ f ≫ (braid F X Y').hom = (braid F X Y).hom ≫ f ▷ X := by
  have := braid_natural F (𝟙 X) f
  rwa [MonoidalCategory.id_tensorHom, MonoidalCategory.tensorHom_id] at this

/-- The deformed braiding is natural in its first object. -/
theorem braid_natural_left {X X' : C} (f : X ⟶ X') (Z : C) :
    f ▷ Z ≫ (braid F X' Z).hom = (braid F X Z).hom ≫ Z ◁ f := by
  have := braid_natural F f (𝟙 Z)
  rwa [MonoidalCategory.id_tensorHom, MonoidalCategory.tensorHom_id] at this

end AdmFamily

/-- A monoidal structure is determined by its operations. -/
theorem monoidalCategory_eq {C : Type*} [Category C] {M M' : MonoidalCategory C}
    (h : M.toMonoidalCategoryStruct = M'.toMonoidalCategoryStruct) : M = M' := by
  cases M; cases M'; cases h; rfl

/-- The category `C` with the deformed tensor structure. -/
def Deformed {Ψ : CatAssociator C} {I : InfBraiding C} (_F : AdmFamily Ψ I) : Type u := C

namespace Deformed

variable {Ψ : CatAssociator C} {I : InfBraiding C} (F : AdmFamily Ψ I)

instance : Category (Deformed F) := inferInstanceAs (Category C)

instance : MonoidalCategoryStruct (Deformed F) where
  tensorObj X Y := (MonoidalCategoryStruct.tensorObj (C := C) X Y : C)
  whiskerLeft X _ _ f := MonoidalCategoryStruct.whiskerLeft (C := C) X f
  whiskerRight f Y := MonoidalCategoryStruct.whiskerRight (C := C) f Y
  tensorHom f g := MonoidalCategoryStruct.tensorHom (C := C) f g
  tensorUnit := (𝟙_ C : C)
  associator X Y Z := F.assoc X Y Z
  leftUnitor X := MonoidalCategoryStruct.leftUnitor (C := C) X
  rightUnitor X := MonoidalCategoryStruct.rightUnitor (C := C) X

/-- **The deformed monoidal category.** -/
instance : MonoidalCategory (Deformed F) where
  tensorHom_def f g := MonoidalCategory.tensorHom_def (C := C) f g
  id_tensorHom_id X Y := MonoidalCategory.id_tensorHom_id (C := C) X Y
  tensorHom_comp_tensorHom f g h k := MonoidalCategory.tensorHom_comp_tensorHom (C := C) f g h k
  whiskerLeft_id X Y := MonoidalCategory.whiskerLeft_id (C := C) X Y
  id_whiskerRight X Y := MonoidalCategory.id_whiskerRight (C := C) X Y
  associator_naturality f g h := F.assoc_natural f g h
  leftUnitor_naturality f := MonoidalCategory.leftUnitor_naturality (C := C) f
  rightUnitor_naturality f := MonoidalCategory.rightUnitor_naturality (C := C) f
  pentagon W X Y Z := F.pentagon W X Y Z
  triangle X Y := F.triangle X Y

/-- **The deformed braided category.** -/
instance : BraidedCategory (Deformed F) where
  braiding X Y := AdmFamily.braid (C := C) F X Y
  braiding_naturality_right X _ _ f := AdmFamily.braid_natural_right (C := C) F X f
  braiding_naturality_left f Z := AdmFamily.braid_natural_left (C := C) F f Z
  hexagon_forward X Y Z := F.hexagon_forward X Y Z
  hexagon_reverse X Y Z := F.hexagon_reverse X Y Z

end Deformed

end QOU.KZ.AssociatorLaws
