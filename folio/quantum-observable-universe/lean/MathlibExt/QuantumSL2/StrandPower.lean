import MathlibExt.QuantumSL2.HalfTwist

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Tensor powers of an object under a monoidal functor

`strands X m` is the `m`-th tensor power of `X`. A monoidal functor `F` takes a map between tensor powers of `X` to a map between
tensor powers of `F X` (`strandMap`). When the category is braided, this map slides past a further strand, for the braiding and
for its inverse (`strandMap_natural`, `strandMap_natural_inv`).
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory Functor.LaxMonoidal Functor.OplaxMonoidal

namespace MathlibExt.QuantumSL2

universe v₁ v₂ u₁ u₂ u

section Monoidal

variable {C : Type u₁} [Category.{v₁} C] [MonoidalCategory C]
variable {D : Type u₂} [Category.{v₂} D] [MonoidalCategory D]

/-- The tensor power `(⋯(𝟙 ⊗ X) ⊗ ⋯) ⊗ X` with `m` factors `X`. -/
def strands (X : C) : ℕ → C
  | 0 => 𝟙_ C
  | m + 1 => strands X m ⊗ X

/-- The image of a tensor power is the tensor power of the image. -/
def strandsIso (F : C ⥤ D) [F.Monoidal] (X : C) : ∀ m, F.obj (strands X m) ≅ strands (F.obj X) m
  | 0 => (Functor.Monoidal.εIso F).symm
  | m + 1 => (Functor.Monoidal.μIso F (strands X m) X).symm ≪≫ whiskerRightIso (strandsIso F X m) (F.obj X)

/-- The image of a map between tensor powers, as a map between the tensor powers of the image. -/
def strandMap (F : C ⥤ D) [F.Monoidal] (X : C) {a b : ℕ} (f : strands X a ⟶ strands X b) :
    strands (F.obj X) a ⟶ strands (F.obj X) b :=
  (strandsIso F X a).inv ≫ F.map f ≫ (strandsIso F X b).hom

/-- The last strand passes `m` strands with the crossing `c`. -/
def passStrands (Y : D) (c : Y ⊗ Y ⟶ Y ⊗ Y) : ∀ m, strands Y m ⊗ Y ⟶ Y ⊗ strands Y m
  | 0 => (λ_ Y).hom ≫ (ρ_ Y).inv
  | m + 1 => (α_ _ Y Y).hom ≫ strands Y m ◁ c ≫ (α_ _ Y Y).inv ≫ passStrands Y c m ▷ Y ≫ (α_ Y _ Y).hom

theorem passStrands_fibreEnd [BraidedCategory C] (F : C ⥤ D) [F.Monoidal] (X : C) : ∀ m,
    passStrands (F.obj X) (fibreEnd F X (β_ X X).hom) m =
      (strandsIso F X m).inv ▷ F.obj X ≫ μ F (strands X m) X ≫ F.map (β_ (strands X m) X).hom ≫ δ F X (strands X m) ≫
        F.obj X ◁ (strandsIso F X m).hom
  | 0 => by
    have h : (β_ (strands X 0) X).hom = (λ_ X).hom ≫ (ρ_ X).inv := braiding_tensorUnit_left X
    rw [h]
    simp [passStrands, strandsIso, strands]
  | m + 1 => by
    have h : (β_ (strands X (m + 1)) X).hom = (α_ (strands X m) X X).hom ≫ strands X m ◁ (β_ X X).hom ≫
        (α_ (strands X m) X X).inv ≫ (β_ (strands X m) X).hom ▷ X ≫ (α_ X (strands X m) X).hom := by
      simp [strands, BraidedCategory.braiding_tensor_left_hom]
    rw [h, passStrands, passStrands_fibreEnd F X m]
    simp only [strandsIso, strands, fibreEnd, F.map_comp, Functor.Monoidal.map_associator, Functor.Monoidal.map_associator_inv,
      Functor.Monoidal.map_whiskerLeft, Functor.Monoidal.map_whiskerRight, Category.assoc]
    simp only [Iso.trans_inv, Iso.trans_hom, Iso.symm_inv, Iso.symm_hom, whiskerRightIso_inv, whiskerRightIso_hom,
      Functor.Monoidal.μIso_hom, Functor.Monoidal.μIso_inv, comp_whiskerRight, MonoidalCategory.whiskerLeft_comp, Category.assoc,
      Functor.Monoidal.μ_δ_assoc, Functor.Monoidal.whiskerRight_μ_δ_assoc, Functor.Monoidal.whiskerLeft_μ_δ_assoc]
    have e : ∀ {S T Y : D} (s : S ⟶ T) (g : Y ⊗ Y ⟶ Y ⊗ Y), (α_ S Y Y).hom ≫ S ◁ g ≫ (α_ S Y Y).inv ≫ s ▷ Y ▷ Y =
        s ▷ Y ▷ Y ≫ (α_ T Y Y).hom ≫ T ◁ g ≫ (α_ T Y Y).inv := fun {S T Y} s g => by
      rw [← associator_inv_naturality_left, whisker_exchange_assoc, associator_naturality_left_assoc]
    have e' := congrArg (· ≫ μ F (strands X m) X ▷ F.obj X ≫ F.map (β_ (strands X m) X).hom ▷ F.obj X ≫
      δ F X (strands X m) ▷ F.obj X ≫ (α_ (F.obj X) (F.obj (strands X m)) (F.obj X)).hom ≫
        F.obj X ◁ (strandsIso F X m).hom ▷ F.obj X)
      (e (strandsIso F X m).inv (μ F X X ≫ F.map (β_ X X).hom ≫ δ F X X))
    simpa only [MonoidalCategory.whiskerLeft_comp, Category.assoc, associator_naturality_middle] using e'

/-- The image of a map between tensor powers slides past a further strand. -/
theorem strandMap_natural [BraidedCategory C] (F : C ⥤ D) [F.Monoidal] (X : C) {a b : ℕ} (f : strands X a ⟶ strands X b) :
    strandMap F X f ▷ F.obj X ≫ passStrands (F.obj X) (fibreEnd F X (β_ X X).hom) b =
      passStrands (F.obj X) (fibreEnd F X (β_ X X).hom) a ≫ F.obj X ◁ strandMap F X f := by
  rw [passStrands_fibreEnd, passStrands_fibreEnd]
  have h := congrArg F.map (BraidedCategory.braiding_naturality_left f X)
  rw [F.map_comp, F.map_comp, Functor.Monoidal.map_whiskerLeft, Functor.Monoidal.map_whiskerRight] at h
  have h' := congrArg (fun g => (strandsIso F X a).inv ▷ F.obj X ≫ μ F (strands X a) X ≫ g ≫ δ F X (strands X b) ≫
    F.obj X ◁ (strandsIso F X b).hom) h
  simp only [Category.assoc, Functor.Monoidal.μ_δ_assoc] at h'
  simp only [strandMap, comp_whiskerRight, Category.assoc, MonoidalCategory.whiskerLeft_comp, hom_inv_whiskerRight_assoc,
    whiskerLeft_hom_inv_assoc]
  exact h'

theorem strandMap_natural_inv [BraidedCategory C] (F : C ⥤ D) [F.Monoidal] (X : C) {a b : ℕ} (f : strands X a ⟶ strands X b) :
    strandMap F X f ▷ F.obj X ≫ passStrands (F.obj X) (fibreEnd F X (β_ X X).inv) b =
      passStrands (F.obj X) (fibreEnd F X (β_ X X).inv) a ≫ F.obj X ◁ strandMap F X f :=
  @strandMap_natural C _ _ D _ _ (reverseBraiding C) F _ X a b f

@[simp] theorem strandMap_id (F : C ⥤ D) [F.Monoidal] (X : C) (a : ℕ) : strandMap F X (𝟙 (strands X a)) = 𝟙 _ := by
  simp [strandMap]

theorem strandMap_comp (F : C ⥤ D) [F.Monoidal] (X : C) {a b c : ℕ} (f : strands X a ⟶ strands X b)
    (g : strands X b ⟶ strands X c) : strandMap F X (f ≫ g) = strandMap F X f ≫ strandMap F X g := by
  simp [strandMap]

theorem strandMap_whisker (F : C ⥤ D) [F.Monoidal] (X : C) {a b : ℕ} (f : strands X a ⟶ strands X b) :
    strandMap F X (a := a + 1) (b := b + 1) (f ▷ X) = strandMap F X f ▷ F.obj X := by
  simp only [strandMap, strandsIso, Iso.trans_inv, Iso.trans_hom, Iso.symm_inv, Iso.symm_hom, whiskerRightIso_inv,
    whiskerRightIso_hom, Functor.Monoidal.μIso_hom, Functor.Monoidal.μIso_inv, comp_whiskerRight, Category.assoc]
  rw [Functor.Monoidal.map_whiskerRight]
  simp only [Category.assoc, Functor.Monoidal.μ_δ_assoc]

/-- The map `1 ⊗ η'` that adds two strands after `m` strands. -/
def strandCup {X : C} (η' : 𝟙_ C ⟶ X ⊗ X) (m : ℕ) : strands X m ⟶ strands X (m + 1 + 1) :=
  (ρ_ _).inv ≫ strands X m ◁ η' ≫ (α_ _ X X).inv

/-- The map `1 ⊗ ε'` that joins the last two of `m + 2` strands. -/
def strandCap {X : C} (ε' : X ⊗ X ⟶ 𝟙_ C) (m : ℕ) : strands X (m + 1 + 1) ⟶ strands X m :=
  (α_ _ X X).hom ≫ strands X m ◁ ε' ≫ (ρ_ _).hom

theorem strandMap_cup (F : C ⥤ D) [F.Monoidal] (X : C) (η' : 𝟙_ C ⟶ X ⊗ X) (m : ℕ) :
    strandMap F X (strandCup η' m) = strandCup (fibreCoform F X η') m := by
  have h : strandMap F X (strandCup η' m) ≫ (strandsIso F X (m + 1 + 1)).inv =
      (strandsIso F X m).inv ≫ F.map (strandCup η' m) := by simp [strandMap]
  rw [← cancel_mono (strandsIso F X (m + 1 + 1)).inv, h]
  simp only [strandCup, strandsIso, strands, fibreCoform, Iso.trans_inv, Iso.symm_inv, whiskerRightIso_inv,
    Functor.Monoidal.μIso_hom, comp_whiskerRight, F.map_comp, Functor.Monoidal.map_associator_inv,
    Functor.Monoidal.map_whiskerLeft, Functor.Monoidal.map_rightUnitor_inv, MonoidalCategory.whiskerLeft_comp, Category.assoc]
  have e : ∀ {S T Y : D} (s : S ⟶ T) (g : 𝟙_ D ⟶ Y ⊗ Y), (ρ_ S).inv ≫ S ◁ g ≫ (α_ S Y Y).inv ≫ s ▷ Y ▷ Y =
      s ≫ (ρ_ T).inv ≫ T ◁ g ≫ (α_ T Y Y).inv := fun {S T Y} s g => by
    rw [← associator_inv_naturality_left, whisker_exchange_assoc, rightUnitor_inv_naturality_assoc]
  have e' := congrArg (· ≫ μ F (strands X m) X ▷ F.obj X ≫ μ F (strands X m ⊗ X) X)
    (e (strandsIso F X m).inv (ε F ≫ F.map η' ≫ δ F X X))
  simp only [MonoidalCategory.whiskerLeft_comp, Category.assoc] at e'
  simpa only [Functor.Monoidal.μ_δ_assoc] using e'.symm

theorem strandMap_cap (F : C ⥤ D) [F.Monoidal] (X : C) (ε' : X ⊗ X ⟶ 𝟙_ C) (m : ℕ) :
    strandMap F X (strandCap ε' m) = strandCap (fibreForm F X ε') m := by
  have h : (strandsIso F X (m + 1 + 1)).hom ≫ strandMap F X (strandCap ε' m) =
      F.map (strandCap ε' m) ≫ (strandsIso F X m).hom := by simp [strandMap]
  rw [← cancel_epi (strandsIso F X (m + 1 + 1)).hom, h]
  simp only [strandCap, strandsIso, strands, fibreForm, Iso.trans_hom, Iso.symm_hom, whiskerRightIso_hom,
    Functor.Monoidal.μIso_inv, comp_whiskerRight, F.map_comp, Functor.Monoidal.map_associator,
    Functor.Monoidal.map_whiskerLeft, Functor.Monoidal.map_rightUnitor, MonoidalCategory.whiskerLeft_comp, Category.assoc]
  have e : ∀ {S T Y : D} (s : S ⟶ T) (g : Y ⊗ Y ⟶ 𝟙_ D), s ▷ Y ▷ Y ≫ (α_ T Y Y).hom ≫ T ◁ g ≫ (ρ_ T).hom =
      (α_ S Y Y).hom ≫ S ◁ g ≫ (ρ_ S).hom ≫ s := fun {S T Y} s g => by
    rw [associator_naturality_left_assoc, ← whisker_exchange_assoc, rightUnitor_naturality]
  have e' := congrArg (δ F (strands X m ⊗ X) X ≫ δ F (strands X m) X ▷ F.obj X ≫ ·)
    (e (strandsIso F X m).hom (μ F X X ≫ F.map ε' ≫ η F))
  simp only [MonoidalCategory.whiskerLeft_comp, Category.assoc] at e'
  simpa only [Functor.Monoidal.μ_δ_assoc] using e'.symm

end Monoidal

end MathlibExt.QuantumSL2
