import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.CategoryTheory.Monoidal.Subcategory
import Mathlib.CategoryTheory.Monoidal.Rigid.Braided
import MathlibExt.FreeFiniteDual
import Mathlib.RingTheory.TensorProduct.Finite
import Mathlib.LinearAlgebra.FreeModule.Finite.Basic

/-!
# Free finite modules over a commutative ring form a rigid category

`FreeFinModuleCat R` is the full monoidal subcategory of `ModuleCat R` on the
modules that are free of finite rank.  Mathlib's `FGModuleCat` is rigid only over
a field (its coevaluation is built from `Basis.ofVectorSpace`); this file
uses the coevaluation over an arbitrary commutative ring built in
`MathlibExt.FreeFiniteDual`.  Duals are
`Module.Dual R V`, evaluation is `contractLeft`, coevaluation is
`1 ↦ Σ bᵢ ⊗ bᵢ*`.  The left-rigid half comes from the symmetric braiding.

Pure algebra over `R`: no field, no ordering, no analytic input.  Built for the
QOU witness programme (bean `qou-aawz`): a QOU needs a *rigid* `R`-linear
category, and `ModuleCat R` is not rigid.
-/

open CategoryTheory MonoidalCategory TensorProduct Module

universe w

namespace QOU.FreeFin

variable (R : Type w) [CommRing R]

/-- Free and finite `R`-modules. -/
def isFreeFin : ObjectProperty (ModuleCat.{w} R) :=
  fun M => Module.Free R M ∧ Module.Finite R M

instance : (isFreeFin R).IsMonoidal where
  prop_unit := ⟨inferInstanceAs (Module.Free R R), inferInstanceAs (Module.Finite R R)⟩
  prop_tensor X Y hX hY := by
    obtain ⟨h1, h2⟩ := hX; obtain ⟨h3, h4⟩ := hY
    exact ⟨inferInstanceAs (Module.Free R (X ⊗[R] Y)), inferInstanceAs (Module.Finite R (X ⊗[R] Y))⟩

abbrev FreeFinModuleCat := (isFreeFin R).FullSubcategory

variable {R}

variable (V : FreeFinModuleCat R)

instance : Module.Free R V.obj := V.2.1
instance : Module.Finite R V.obj := V.2.2

def dual : FreeFinModuleCat R :=
  ⟨ModuleCat.of R (Module.Dual R V.obj), inferInstanceAs (Module.Free R (Module.Dual R V.obj)),
    inferInstanceAs (Module.Finite R (Module.Dual R V.obj))⟩

noncomputable def coeval : 𝟙_ (FreeFinModuleCat R) ⟶ V ⊗ dual V :=
  ObjectProperty.homMk <| ModuleCat.ofHom <| coevalFree V.obj

def eval : dual V ⊗ V ⟶ 𝟙_ (FreeFinModuleCat R) :=
  ObjectProperty.homMk <| ModuleCat.ofHom <| contractLeft R V.obj

private theorem coevaluation_evaluation :
    letI V' : FreeFinModuleCat R := dual V
    V' ◁ coeval V ≫ (α_ V' V V').inv ≫ eval V ▷ V' =
      (ρ_ V').hom ≫ (λ_ V').inv := by
  ext : 2
  exact contractLeft_assoc_coevalFree V.obj

private theorem evaluation_coevaluation :
    coeval V ▷ V ≫ (α_ V (dual V) V).hom ≫ V ◁ eval V =
      (λ_ V).hom ≫ (ρ_ V).inv := by
  ext : 2
  exact contractLeft_assoc_coevalFree' V.obj

noncomputable instance exactPairing : ExactPairing V (dual V) where
  coevaluation' := coeval V
  evaluation' := eval V
  coevaluation_evaluation' := coevaluation_evaluation V
  evaluation_coevaluation' := evaluation_coevaluation V

noncomputable instance rightDual : HasRightDual V := ⟨dual V⟩

noncomputable instance rightRigidCategory : RightRigidCategory (FreeFinModuleCat R) where

/-- Lean 4.35 port: Mathlib no longer registers `rigidCategoryOfRightRigidCategory` as an
instance, so the (symmetric, right-rigid) category is made rigid here explicitly. -/
noncomputable instance rigidCategory : RigidCategory (FreeFinModuleCat R) :=
  BraidedCategory.rigidCategoryOfRightRigidCategory (C := FreeFinModuleCat R)

noncomputable example : RigidCategory (FreeFinModuleCat R) := inferInstance


section lin
variable {X Y Z X' Y' : FreeFinModuleCat R}

/-- A linear map as a morphism of `FreeFinModuleCat`. -/
def fh (f : X.obj →ₗ[R] Y.obj) : X ⟶ Y := ObjectProperty.homMk (ModuleCat.ofHom f)

lemma fh_comp (f : X.obj →ₗ[R] Y.obj) (g : Y.obj →ₗ[R] Z.obj) :
    fh f ≫ fh g = fh (g ∘ₗ f) := rfl

lemma fh_tensorHom (f : X.obj →ₗ[R] X'.obj) (g : Y.obj →ₗ[R] Y'.obj) :
    (fh f ⊗ₘ fh g) = (fh (TensorProduct.map f g) : X ⊗ Y ⟶ X' ⊗ Y') := rfl

lemma fh_whiskerLeft (f : Y.obj →ₗ[R] Y'.obj) :
    X ◁ fh f = (fh (LinearMap.lTensor X.obj f) : X ⊗ Y ⟶ X ⊗ Y') := rfl

lemma fh_whiskerRight (f : X.obj →ₗ[R] X'.obj) :
    fh f ▷ Y = (fh (LinearMap.rTensor Y.obj f) : X ⊗ Y ⟶ X' ⊗ Y) := rfl

lemma assoc_hom_eq : (α_ X Y Z).hom =
    fh (X := (X ⊗ Y) ⊗ Z) (Y := X ⊗ (Y ⊗ Z))
      (TensorProduct.assoc R X.obj Y.obj Z.obj).toLinearMap := rfl
lemma assoc_inv_eq : (α_ X Y Z).inv =
    fh (X := X ⊗ (Y ⊗ Z)) (Y := (X ⊗ Y) ⊗ Z)
      (TensorProduct.assoc R X.obj Y.obj Z.obj).symm.toLinearMap := rfl
lemma leftUnitor_hom_eq : (λ_ X).hom =
    fh (X := 𝟙_ _ ⊗ X) (Y := X) (TensorProduct.lid R X.obj).toLinearMap := rfl
lemma leftUnitor_inv_eq : (λ_ X).inv =
    fh (X := X) (Y := 𝟙_ _ ⊗ X) (TensorProduct.lid R X.obj).symm.toLinearMap := rfl
lemma rightUnitor_hom_eq : (ρ_ X).hom =
    fh (X := X ⊗ 𝟙_ _) (Y := X) (TensorProduct.rid R X.obj).toLinearMap := rfl
lemma rightUnitor_inv_eq : (ρ_ X).inv =
    fh (X := X) (Y := X ⊗ 𝟙_ _) (TensorProduct.rid R X.obj).symm.toLinearMap := rfl
lemma braiding_hom_eq : (β_ X Y).hom =
    fh (X := X ⊗ Y) (Y := Y ⊗ X) (TensorProduct.comm R X.obj Y.obj).toLinearMap := rfl
lemma id_eq : 𝟙 X = fh LinearMap.id := rfl

lemma fh_inj {f g : X.obj →ₗ[R] Y.obj} (h : f = g) : fh f = fh g := by rw [h]

end lin

end QOU.FreeFin
