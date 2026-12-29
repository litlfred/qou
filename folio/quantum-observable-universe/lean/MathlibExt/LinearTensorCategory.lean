import MathlibExt.Ribbon
import Mathlib.CategoryTheory.Linear.Basic
import Mathlib.CategoryTheory.Monoidal.Linear
import Mathlib.CategoryTheory.Monoidal.Rigid.Basic
import Mathlib.LinearAlgebra.TensorProduct.Basic
import Mathlib.LinearAlgebra.TensorProduct.Map

/-!
# The tensor product of two linear categories

Let `C` and `D` be categories that are linear over a commutative ring `R`. The objects of `LinTensor R C D` are the pairs of an
object of `C` and an object of `D`, and the morphisms are the tensor products over `R` of the modules of morphisms. This is the
naive tensor product `C ⊗ D`: no direct sums or kernels are added.

If `C` and `D` are monoidal, braided, balanced or rigid, then so is `LinTensor R C D`, factor by factor. All equations are checked
on the morphisms `pure f g`, which span.
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory

namespace MathlibExt

universe w v₁ v₂ u₁ u₂

/-- The objects of the tensor product of two linear categories: pairs of objects. -/
@[ext] structure LinTensor (R : Type w) (C : Type u₁) (D : Type u₂) where
  /-- The object of the first category. -/
  fst : C
  /-- The object of the second category. -/
  snd : D

namespace LinTensor

variable {R : Type w} [CommRing R] {C : Type u₁} [Category.{v₁} C] [Preadditive C] [Linear R C] {D : Type u₂} [Category.{v₂} D]
  [Preadditive D] [Linear R D]

section Category

open TensorProduct

noncomputable instance : CategoryStruct.{max v₁ v₂} (LinTensor R C D) where
  Hom X Y := (X.fst ⟶ Y.fst) ⊗[R] (X.snd ⟶ Y.snd)
  id X := 𝟙 X.fst ⊗ₜ 𝟙 X.snd
  comp {X Y Z} f g := TensorProduct.map₂ (Linear.comp (S := R) X.fst Y.fst Z.fst) (Linear.comp (S := R) X.snd Y.snd Z.snd) f g

noncomputable instance instAddCommGroupHom (X Y : LinTensor R C D) : AddCommGroup (X ⟶ Y) :=
  inferInstanceAs (AddCommGroup ((X.fst ⟶ Y.fst) ⊗[R] (X.snd ⟶ Y.snd)))

noncomputable instance instModuleHom (X Y : LinTensor R C D) : Module R (X ⟶ Y) :=
  inferInstanceAs (Module R ((X.fst ⟶ Y.fst) ⊗[R] (X.snd ⟶ Y.snd)))

/-- The pair of two morphisms. -/
def pure {X Y : LinTensor R C D} (f : X.fst ⟶ Y.fst) (g : X.snd ⟶ Y.snd) : X ⟶ Y := f ⊗ₜ[R] g

/-- Every morphism is a sum of pairs. -/
theorem hom_induction {X Y : LinTensor R C D} {P : (X ⟶ Y) → Prop} (f : X ⟶ Y) (h : ∀ a b, P (pure a b)) (h0 : P 0)
    (ha : ∀ f g, P f → P g → P (f + g)) : P f :=
  TensorProduct.induction_on f h0 h ha

theorem id_eq (X : LinTensor R C D) : 𝟙 X = pure (𝟙 X.fst) (𝟙 X.snd) := rfl

theorem pure_add_left {X Y : LinTensor R C D} (f f' : X.fst ⟶ Y.fst) (g : X.snd ⟶ Y.snd) :
    pure (R := R) (X := X) (Y := Y) (f + f') g = pure f g + pure f' g := TensorProduct.add_tmul _ _ _

theorem pure_add_right {X Y : LinTensor R C D} (f : X.fst ⟶ Y.fst) (g g' : X.snd ⟶ Y.snd) :
    pure (R := R) (X := X) (Y := Y) f (g + g') = pure f g + pure f g' := TensorProduct.tmul_add _ _ _

theorem pure_smul_left {X Y : LinTensor R C D} (r : R) (f : X.fst ⟶ Y.fst) (g : X.snd ⟶ Y.snd) :
    pure (R := R) (X := X) (Y := Y) (r • f) g = r • pure f g := TensorProduct.smul_tmul' _ _ _

theorem pure_smul_right {X Y : LinTensor R C D} (r : R) (f : X.fst ⟶ Y.fst) (g : X.snd ⟶ Y.snd) :
    pure (R := R) (X := X) (Y := Y) f (r • g) = r • pure f g := TensorProduct.tmul_smul _ _ _

theorem pure_zero_right {X Y : LinTensor R C D} (f : X.fst ⟶ Y.fst) :
    pure (R := R) (X := X) (Y := Y) f 0 = 0 := TensorProduct.tmul_zero _ _

theorem add_comp' {X Y Z : LinTensor R C D} (f f' : X ⟶ Y) (g : Y ⟶ Z) : (f + f') ≫ g = f ≫ g + f' ≫ g :=
  LinearMap.map_add₂ (TensorProduct.map₂ (Linear.comp (S := R) X.fst Y.fst Z.fst) (Linear.comp (S := R) X.snd Y.snd Z.snd)) f f' g

theorem comp_add' {X Y Z : LinTensor R C D} (f : X ⟶ Y) (g g' : Y ⟶ Z) : f ≫ (g + g') = f ≫ g + f ≫ g' :=
  map_add (TensorProduct.map₂ (Linear.comp (S := R) X.fst Y.fst Z.fst) (Linear.comp (S := R) X.snd Y.snd Z.snd) f) g g'

theorem smul_comp' {X Y Z : LinTensor R C D} (r : R) (f : X ⟶ Y) (g : Y ⟶ Z) : (r • f) ≫ g = r • f ≫ g :=
  LinearMap.map_smul₂ (TensorProduct.map₂ (Linear.comp (S := R) X.fst Y.fst Z.fst) (Linear.comp (S := R) X.snd Y.snd Z.snd)) r f g

theorem comp_smul' {X Y Z : LinTensor R C D} (r : R) (f : X ⟶ Y) (g : Y ⟶ Z) : f ≫ (r • g) = r • f ≫ g :=
  map_smul (TensorProduct.map₂ (Linear.comp (S := R) X.fst Y.fst Z.fst) (Linear.comp (S := R) X.snd Y.snd Z.snd) f) r g

theorem zero_comp' {X Y Z : LinTensor R C D} (g : Y ⟶ Z) : (0 : X ⟶ Y) ≫ g = 0 := by
  simpa using smul_comp' (0 : R) (0 : X ⟶ Y) g

theorem comp_zero' {X Y Z : LinTensor R C D} (f : X ⟶ Y) : f ≫ (0 : Y ⟶ Z) = 0 := by
  simpa using comp_smul' (0 : R) f (0 : Y ⟶ Z)

theorem pure_comp {X Y Z : LinTensor R C D} (f : X.fst ⟶ Y.fst) (g : X.snd ⟶ Y.snd) (f' : Y.fst ⟶ Z.fst) (g' : Y.snd ⟶ Z.snd) :
    (pure f g : X ⟶ Y) ≫ (pure f' g' : Y ⟶ Z) = pure (f ≫ f') (g ≫ g') := rfl

noncomputable instance : Category.{max v₁ v₂} (LinTensor R C D) where
  id_comp f := by
    induction f using hom_induction with
    | h a b => rw [id_eq, pure_comp, Category.id_comp, Category.id_comp]
    | h0 => exact comp_zero' _
    | ha f g hf hg => rw [comp_add', hf, hg]
  comp_id f := by
    induction f using hom_induction with
    | h a b => rw [id_eq, pure_comp, Category.comp_id, Category.comp_id]
    | h0 => exact zero_comp' _
    | ha f g hf hg => rw [add_comp', hf, hg]
  assoc f g h := by
    induction f using hom_induction with
    | h0 => simp only [zero_comp']
    | ha f f' hf hf' => simp only [add_comp', hf, hf']
    | h a b =>
      induction g using hom_induction with
      | h0 => simp only [zero_comp', comp_zero']
      | ha f f' hf hf' => simp only [add_comp', comp_add', hf, hf']
      | h a' b' =>
        induction h using hom_induction with
        | h0 => simp only [comp_zero']
        | ha f f' hf hf' => simp only [comp_add', hf, hf']
        | h a'' b'' => simp only [pure_comp, Category.assoc]

noncomputable instance : Preadditive (LinTensor R C D) where
  homGroup X Y := instAddCommGroupHom X Y
  add_comp _ _ _ := add_comp'
  comp_add _ _ _ := comp_add'

noncomputable instance : Linear R (LinTensor R C D) where
  homModule X Y := instModuleHom X Y
  smul_comp _ _ _ := smul_comp'
  comp_smul _ _ _ f r g := comp_smul' r f g

/-- The pair of two isomorphisms. -/
@[simps] noncomputable def pureIso {X Y : LinTensor R C D} (f : X.fst ≅ Y.fst) (g : X.snd ≅ Y.snd) : X ≅ Y where
  hom := pure f.hom g.hom
  inv := pure f.inv g.inv
  hom_inv_id := by rw [pure_comp, f.hom_inv_id, g.hom_inv_id, id_eq]
  inv_hom_id := by rw [pure_comp, f.inv_hom_id, g.inv_hom_id, id_eq]

end Category

section Monoidal

variable [MonoidalCategory C] [MonoidalPreadditive C] [MonoidalLinear R C] [MonoidalCategory D] [MonoidalPreadditive D]
  [MonoidalLinear R D]

/-- The tensor product of morphisms is bilinear. -/
def tensorBilin (R : Type w) [CommRing R] {C : Type u₁} [Category.{v₁} C] [Preadditive C] [Linear R C] [MonoidalCategory C]
    [MonoidalPreadditive C] [MonoidalLinear R C] (X₁ Y₁ X₂ Y₂ : C) : (X₁ ⟶ Y₁) →ₗ[R] (X₂ ⟶ Y₂) →ₗ[R] (X₁ ⊗ X₂ ⟶ Y₁ ⊗ Y₂) :=
  LinearMap.mk₂ R (fun f g => f ⊗ₘ g)
    (fun f f' g => by simp [tensorHom_def, Preadditive.add_comp])
    (fun r f g => by simp [tensorHom_def])
    (fun f g g' => by simp [tensorHom_def, Preadditive.comp_add])
    (fun r f g => by simp [tensorHom_def])

/-- The tensor product of two morphisms. -/
noncomputable def tens {X₁ Y₁ X₂ Y₂ : LinTensor R C D} (f : X₁ ⟶ Y₁) (g : X₂ ⟶ Y₂) :
    (⟨X₁.fst ⊗ X₂.fst, X₁.snd ⊗ X₂.snd⟩ : LinTensor R C D) ⟶ ⟨Y₁.fst ⊗ Y₂.fst, Y₁.snd ⊗ Y₂.snd⟩ :=
  TensorProduct.map₂ (tensorBilin R X₁.fst Y₁.fst X₂.fst Y₂.fst) (tensorBilin R X₁.snd Y₁.snd X₂.snd Y₂.snd) f g

theorem pure_tens {X₁ Y₁ X₂ Y₂ : LinTensor R C D} (f : X₁.fst ⟶ Y₁.fst) (g : X₁.snd ⟶ Y₁.snd) (f' : X₂.fst ⟶ Y₂.fst)
    (g' : X₂.snd ⟶ Y₂.snd) : tens (R := R) (X₁ := X₁) (Y₁ := Y₁) (X₂ := X₂) (Y₂ := Y₂) (pure f g) (pure f' g') =
      pure (f ⊗ₘ f') (g ⊗ₘ g') := rfl

theorem add_tens {X₁ Y₁ X₂ Y₂ : LinTensor R C D} (f f' : X₁ ⟶ Y₁) (g : X₂ ⟶ Y₂) : tens (f + f') g = tens f g + tens f' g :=
  LinearMap.map_add₂ (TensorProduct.map₂ (tensorBilin R X₁.fst Y₁.fst X₂.fst Y₂.fst)
    (tensorBilin R X₁.snd Y₁.snd X₂.snd Y₂.snd)) f f' g

theorem tens_add {X₁ Y₁ X₂ Y₂ : LinTensor R C D} (f : X₁ ⟶ Y₁) (g g' : X₂ ⟶ Y₂) : tens f (g + g') = tens f g + tens f g' :=
  map_add (TensorProduct.map₂ (tensorBilin R X₁.fst Y₁.fst X₂.fst Y₂.fst)
    (tensorBilin R X₁.snd Y₁.snd X₂.snd Y₂.snd) f) g g'

theorem smul_tens {X₁ Y₁ X₂ Y₂ : LinTensor R C D} (r : R) (f : X₁ ⟶ Y₁) (g : X₂ ⟶ Y₂) : tens (r • f) g = r • tens f g :=
  LinearMap.map_smul₂ (TensorProduct.map₂ (tensorBilin R X₁.fst Y₁.fst X₂.fst Y₂.fst)
    (tensorBilin R X₁.snd Y₁.snd X₂.snd Y₂.snd)) r f g

theorem tens_smul {X₁ Y₁ X₂ Y₂ : LinTensor R C D} (r : R) (f : X₁ ⟶ Y₁) (g : X₂ ⟶ Y₂) : tens f (r • g) = r • tens f g :=
  map_smul (TensorProduct.map₂ (tensorBilin R X₁.fst Y₁.fst X₂.fst Y₂.fst)
    (tensorBilin R X₁.snd Y₁.snd X₂.snd Y₂.snd) f) r g

theorem zero_tens {X₁ Y₁ X₂ Y₂ : LinTensor R C D} (g : X₂ ⟶ Y₂) : tens (0 : X₁ ⟶ Y₁) g = 0 := by
  simpa using smul_tens (0 : R) (0 : X₁ ⟶ Y₁) g

theorem tens_zero {X₁ Y₁ X₂ Y₂ : LinTensor R C D} (f : X₁ ⟶ Y₁) : tens f (0 : X₂ ⟶ Y₂) = 0 := by
  simpa using tens_smul (0 : R) f (0 : X₂ ⟶ Y₂)

theorem tens_comp {X₁ Y₁ Z₁ X₂ Y₂ Z₂ : LinTensor R C D} (f : X₁ ⟶ Y₁) (g : X₂ ⟶ Y₂) (f' : Y₁ ⟶ Z₁) (g' : Y₂ ⟶ Z₂) :
    tens f g ≫ tens f' g' = tens (f ≫ f') (g ≫ g') := by
  induction f using hom_induction with
  | h0 => simp only [zero_tens, Limits.zero_comp]
  | ha _ _ h h' => simp only [add_tens, Preadditive.add_comp, h, h']
  | h a b =>
    induction g using hom_induction with
    | h0 => simp only [tens_zero, Limits.zero_comp]
    | ha _ _ h h' => simp only [tens_add, Preadditive.add_comp, h, h']
    | h c d =>
      induction f' using hom_induction with
      | h0 => simp only [zero_tens, Limits.comp_zero]
      | ha _ _ h h' => simp only [add_tens, Preadditive.comp_add, h, h']
      | h a' b' =>
        induction g' using hom_induction with
        | h0 => simp only [tens_zero, Limits.comp_zero]
        | ha _ _ h h' => simp only [tens_add, Preadditive.comp_add, h, h']
        | h c' d' => simp only [pure_tens, pure_comp, tensorHom_comp_tensorHom]

noncomputable instance : MonoidalCategoryStruct (LinTensor R C D) where
  tensorObj X Y := ⟨X.fst ⊗ Y.fst, X.snd ⊗ Y.snd⟩
  tensorUnit := ⟨𝟙_ C, 𝟙_ D⟩
  tensorHom f g := tens f g
  whiskerLeft X _ _ f := tens (𝟙 X) f
  whiskerRight f Y := tens f (𝟙 Y)
  associator X Y Z := pureIso (α_ X.fst Y.fst Z.fst) (α_ X.snd Y.snd Z.snd)
  leftUnitor X := pureIso (λ_ X.fst) (λ_ X.snd)
  rightUnitor X := pureIso (ρ_ X.fst) (ρ_ X.snd)

theorem tensorHom_eq {X₁ Y₁ X₂ Y₂ : LinTensor R C D} (f : X₁ ⟶ Y₁) (g : X₂ ⟶ Y₂) : (f ⊗ₘ g) = tens f g := rfl

theorem pure_tensorHom {X₁ Y₁ X₂ Y₂ : LinTensor R C D} (f : X₁.fst ⟶ Y₁.fst) (g : X₁.snd ⟶ Y₁.snd) (f' : X₂.fst ⟶ Y₂.fst)
    (g' : X₂.snd ⟶ Y₂.snd) : (pure (R := R) (X := X₁) (Y := Y₁) f g ⊗ₘ pure (X := X₂) (Y := Y₂) f' g') =
      pure (X := X₁ ⊗ X₂) (Y := Y₁ ⊗ Y₂) (f ⊗ₘ f') (g ⊗ₘ g') := rfl

theorem associator_hom_eq (X Y Z : LinTensor R C D) :
    (α_ X Y Z).hom = pure (α_ X.fst Y.fst Z.fst).hom (α_ X.snd Y.snd Z.snd).hom := rfl
theorem associator_inv_eq (X Y Z : LinTensor R C D) :
    (α_ X Y Z).inv = pure (α_ X.fst Y.fst Z.fst).inv (α_ X.snd Y.snd Z.snd).inv := rfl
theorem leftUnitor_hom_eq (X : LinTensor R C D) : (λ_ X).hom = pure (λ_ X.fst).hom (λ_ X.snd).hom := rfl
theorem leftUnitor_inv_eq (X : LinTensor R C D) : (λ_ X).inv = pure (λ_ X.fst).inv (λ_ X.snd).inv := rfl
theorem rightUnitor_hom_eq (X : LinTensor R C D) : (ρ_ X).hom = pure (ρ_ X.fst).hom (ρ_ X.snd).hom := rfl
theorem rightUnitor_inv_eq (X : LinTensor R C D) : (ρ_ X).inv = pure (ρ_ X.fst).inv (ρ_ X.snd).inv := rfl

noncomputable instance : MonoidalCategory (LinTensor R C D) := MonoidalCategory.ofTensorHom
  (id_tensorHom_id := fun X Y => by rw [id_eq, id_eq, pure_tensorHom, id_tensorHom_id, id_tensorHom_id]; rfl)
  (tensorHom_comp_tensorHom := fun f g f' g' => tens_comp f g f' g')
  (associator_naturality := fun {X₁ X₂ X₃ Y₁ Y₂ Y₃} f g h => by
    simp only [tensorHom_eq]
    induction f using hom_induction with
    | h0 => simp only [zero_tens, Limits.zero_comp, Limits.comp_zero]
    | ha _ _ h h' => simp only [add_tens, Preadditive.add_comp, Preadditive.comp_add, h, h']
    | h a b =>
      induction g using hom_induction with
      | h0 => simp only [zero_tens, tens_zero, Limits.zero_comp, Limits.comp_zero]
      | ha _ _ h h' => simp only [add_tens, tens_add, Preadditive.add_comp, Preadditive.comp_add, h, h']
      | h c d =>
        induction h using hom_induction with
        | h0 => simp only [tens_zero, Limits.zero_comp, Limits.comp_zero]
        | ha _ _ h h' => simp only [tens_add, Preadditive.add_comp, Preadditive.comp_add, h, h']
        | h e f =>
          exact congrArg₂ (fun x y => pure x y) (associator_naturality a c e) (associator_naturality b d f))
  (leftUnitor_naturality := fun {X Y} f => by
    simp only [tensorHom_eq]
    induction f using hom_induction with
    | h0 => simp only [tens_zero, Limits.zero_comp, Limits.comp_zero]
    | ha _ _ h h' => simp only [tens_add, Preadditive.add_comp, Preadditive.comp_add, h, h']
    | h a b =>
      refine congrArg₂ (fun x y => pure x y) ?_ ?_
      · exact (congrArg (· ≫ _) (id_tensorHom _ a)).trans (leftUnitor_naturality a)
      · exact (congrArg (· ≫ _) (id_tensorHom _ b)).trans (leftUnitor_naturality b))
  (rightUnitor_naturality := fun {X Y} f => by
    simp only [tensorHom_eq]
    induction f using hom_induction with
    | h0 => simp only [zero_tens, Limits.zero_comp, Limits.comp_zero]
    | ha _ _ h h' => simp only [add_tens, Preadditive.add_comp, Preadditive.comp_add, h, h']
    | h a b =>
      refine congrArg₂ (fun x y => pure x y) ?_ ?_
      · exact (congrArg (· ≫ _) (tensorHom_id a _)).trans (rightUnitor_naturality a)
      · exact (congrArg (· ≫ _) (tensorHom_id b _)).trans (rightUnitor_naturality b))
  (pentagon := fun W X Y Z => by
    refine congrArg₂ (fun x y => pure x y) ?_ ?_
    · have := MonoidalCategory.pentagon W.fst X.fst Y.fst Z.fst
      rwa [← tensorHom_id, ← id_tensorHom] at this
    · have := MonoidalCategory.pentagon W.snd X.snd Y.snd Z.snd
      rwa [← tensorHom_id, ← id_tensorHom] at this)
  (triangle := fun X Y => by
    refine congrArg₂ (fun x y => pure x y) ?_ ?_
    · have := MonoidalCategory.triangle X.fst Y.fst
      rwa [← tensorHom_id, ← id_tensorHom] at this
    · have := MonoidalCategory.triangle X.snd Y.snd
      rwa [← tensorHom_id, ← id_tensorHom] at this)

theorem whiskerLeft_eq (X : LinTensor R C D) {Y Z : LinTensor R C D} (f : Y ⟶ Z) : X ◁ f = tens (𝟙 X) f := rfl
theorem whiskerRight_eq {X Y : LinTensor R C D} (f : X ⟶ Y) (Z : LinTensor R C D) : f ▷ Z = tens f (𝟙 Z) := rfl

theorem whiskerLeft_pure (X : LinTensor R C D) {Y Z : LinTensor R C D} (f : Y.fst ⟶ Z.fst) (g : Y.snd ⟶ Z.snd) :
    X ◁ pure (R := R) (X := Y) (Y := Z) f g = pure (X := X ⊗ Y) (Y := X ⊗ Z) (X.fst ◁ f) (X.snd ◁ g) := by
  change pure (X := X ⊗ Y) (Y := X ⊗ Z) (𝟙 X.fst ⊗ₘ f) (𝟙 X.snd ⊗ₘ g) = _
  rw [id_tensorHom, id_tensorHom]

theorem pure_whiskerRight {X Y : LinTensor R C D} (f : X.fst ⟶ Y.fst) (g : X.snd ⟶ Y.snd) (Z : LinTensor R C D) :
    pure (R := R) (X := X) (Y := Y) f g ▷ Z = pure (X := X ⊗ Z) (Y := Y ⊗ Z) (f ▷ Z.fst) (g ▷ Z.snd) := by
  change pure (X := X ⊗ Z) (Y := Y ⊗ Z) (f ⊗ₘ 𝟙 Z.fst) (g ⊗ₘ 𝟙 Z.snd) = _
  rw [tensorHom_id, tensorHom_id]

instance : MonoidalPreadditive (LinTensor R C D) where
  whiskerLeft_zero := tens_zero _
  zero_whiskerRight := zero_tens _
  whiskerLeft_add := tens_add _
  add_whiskerRight f g := add_tens f g _

instance : MonoidalLinear R (LinTensor R C D) where
  whiskerLeft_smul _ _ _ r f := tens_smul r _ f
  smul_whiskerRight r _ _ f _ := smul_tens r f _

section Braided

variable [BraidedCategory C] [BraidedCategory D]

noncomputable instance : BraidedCategory (LinTensor R C D) where
  braiding X Y := pureIso (β_ X.fst Y.fst) (β_ X.snd Y.snd)
  braiding_naturality_right X {Y Z} f := by
    induction f using hom_induction with
    | h0 => simp only [MonoidalPreadditive.whiskerLeft_zero, MonoidalPreadditive.zero_whiskerRight, Limits.zero_comp, Limits.comp_zero]
    | ha _ _ h h' => simp only [MonoidalPreadditive.whiskerLeft_add, MonoidalPreadditive.add_whiskerRight, Preadditive.add_comp,
        Preadditive.comp_add, h, h']
    | h a b =>
      rw [whiskerLeft_pure, pure_whiskerRight]
      exact congrArg₂ (fun x y => pure (X := X ⊗ Y) (Y := Z ⊗ X) x y) (BraidedCategory.braiding_naturality_right _ a)
        (BraidedCategory.braiding_naturality_right _ b)
  braiding_naturality_left {X Y} f Z := by
    induction f using hom_induction with
    | h0 => simp only [MonoidalPreadditive.whiskerLeft_zero, MonoidalPreadditive.zero_whiskerRight, Limits.zero_comp, Limits.comp_zero]
    | ha _ _ h h' => simp only [MonoidalPreadditive.whiskerLeft_add, MonoidalPreadditive.add_whiskerRight, Preadditive.add_comp,
        Preadditive.comp_add, h, h']
    | h a b =>
      rw [whiskerLeft_pure, pure_whiskerRight]
      exact congrArg₂ (fun x y => pure (X := X ⊗ Z) (Y := Z ⊗ Y) x y) (BraidedCategory.braiding_naturality_left a _)
        (BraidedCategory.braiding_naturality_left b _)
  hexagon_forward X Y Z := by
    rw [pureIso_hom, pureIso_hom, pureIso_hom, pure_whiskerRight, whiskerLeft_pure]
    exact congrArg₂ (fun x y => pure (X := (X ⊗ Y) ⊗ Z) (Y := Y ⊗ (Z ⊗ X)) x y) (BraidedCategory.hexagon_forward _ _ _)
      (BraidedCategory.hexagon_forward _ _ _)
  hexagon_reverse X Y Z := by
    rw [pureIso_hom, pureIso_hom, pureIso_hom, pure_whiskerRight, whiskerLeft_pure]
    exact congrArg₂ (fun x y => pure (X := X ⊗ (Y ⊗ Z)) (Y := (Z ⊗ X) ⊗ Y) x y) (BraidedCategory.hexagon_reverse _ _ _)
      (BraidedCategory.hexagon_reverse _ _ _)

theorem braiding_hom_eq (X Y : LinTensor R C D) : (β_ X Y).hom = pure (β_ X.fst Y.fst).hom (β_ X.snd Y.snd).hom := rfl
theorem braiding_inv_eq (X Y : LinTensor R C D) : (β_ X Y).inv = pure (β_ X.fst Y.fst).inv (β_ X.snd Y.snd).inv := rfl

noncomputable instance [BalancedCategory C] [BalancedCategory D] : BalancedCategory (LinTensor R C D) where
  twist X := pure (BalancedCategory.twist X.fst) (BalancedCategory.twist X.snd)
  twist_isIso X := (pureIso (BalancedCategory.twistIso X.fst) (BalancedCategory.twistIso X.snd)).isIso_hom
  twist_unit := congrArg₂ (fun x y => pure (X := 𝟙_ (LinTensor R C D)) (Y := 𝟙_ (LinTensor R C D)) x y)
    BalancedCategory.twist_unit BalancedCategory.twist_unit
  twist_naturality {X Y} f := by
    induction f using hom_induction with
    | h0 => simp only [Limits.zero_comp, Limits.comp_zero]
    | ha _ _ h h' => simp only [Preadditive.add_comp, Preadditive.comp_add, h, h']
    | h a b =>
      exact congrArg₂ (fun x y => pure (X := X) (Y := Y) x y) (BalancedCategory.twist_naturality a)
        (BalancedCategory.twist_naturality b)
  twist_tensor X Y := congrArg₂ (fun x y => pure (X := X ⊗ Y) (Y := X ⊗ Y) x y) (BalancedCategory.twist_tensor _ _)
    (BalancedCategory.twist_tensor _ _)

theorem twist_eq [BalancedCategory C] [BalancedCategory D] (X : LinTensor R C D) :
    BalancedCategory.twist X = pure (BalancedCategory.twist X.fst) (BalancedCategory.twist X.snd) := rfl

end Braided

/-- The pair of two exact pairings. -/
noncomputable def purePairing (X Y : LinTensor R C D) [ExactPairing X.fst Y.fst] [ExactPairing X.snd Y.snd] : ExactPairing X Y where
  coevaluation' := pure (X := 𝟙_ _) (Y := X ⊗ Y) (η_ X.fst Y.fst) (η_ X.snd Y.snd)
  evaluation' := pure (X := Y ⊗ X) (Y := 𝟙_ _) (ε_ X.fst Y.fst) (ε_ X.snd Y.snd)
  coevaluation_evaluation' := by
    rw [whiskerLeft_pure, pure_whiskerRight]
    exact congrArg₂ (fun x y => pure (X := Y ⊗ 𝟙_ _) (Y := 𝟙_ _ ⊗ Y) x y) (ExactPairing.coevaluation_evaluation _ _)
      (ExactPairing.coevaluation_evaluation _ _)
  evaluation_coevaluation' := by
    rw [whiskerLeft_pure, pure_whiskerRight]
    exact congrArg₂ (fun x y => pure (X := 𝟙_ _ ⊗ X) (Y := X ⊗ 𝟙_ _) x y) (ExactPairing.evaluation_coevaluation _ _)
      (ExactPairing.evaluation_coevaluation _ _)

noncomputable instance [RigidCategory C] [RigidCategory D] : RigidCategory (LinTensor R C D) where
  toRightRigidCategory := @RightRigidCategory.mk _ _ _ fun X => @HasRightDual.mk _ _ _ X ⟨X.fstᘁ, X.sndᘁ⟩
    (@purePairing _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ X ⟨X.fstᘁ, X.sndᘁ⟩ (inferInstanceAs (ExactPairing X.fst X.fstᘁ))
      (inferInstanceAs (ExactPairing X.snd X.sndᘁ)))
  toLeftRigidCategory := @LeftRigidCategory.mk _ _ _ fun X => @HasLeftDual.mk _ _ _ X ⟨ᘁX.fst, ᘁX.snd⟩
    (@purePairing _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ ⟨ᘁX.fst, ᘁX.snd⟩ X (inferInstanceAs (ExactPairing (ᘁX.fst) X.fst))
      (inferInstanceAs (ExactPairing (ᘁX.snd) X.snd)))

end Monoidal

end LinTensor

end MathlibExt
