import Mathlib.CategoryTheory.Monoidal.Linear
import Mathlib.CategoryTheory.Monoidal.Mon_
import Mathlib.CategoryTheory.Monoidal.Preadditive
import Mathlib.Algebra.Star.Basic
import Mathlib.Tactic.Module

/-!
# The convolution of endomorphisms of an algebra in a category with an adjoint

Let `C` be a monoidal category, linear over a commutative star ring `R`, with an adjoint `dag` for
which the associator and the unitors are unitary (`DaggerMonoidal`). For an algebra `X` in `C` with
multiplication `μ` and unit `η`, the convolution of two endomorphisms is `T ⋆ S = μ (T ⊗ S) μ*`.

* `conv_assoc`: `⋆` is associative, because `μ` is.
* `conv_unit_id`: `(η η*) ⋆ 1 = 1`, the unit law.
* `conv_sq`: `(g g*) ⋆ (h h*)` is again of the form `f f*`, so `⋆` preserves positivity.
* `special_of_conv`: if `T = S²` with `S` self-adjoint and invertible, then `T ⋆ T = γ T` says that
  the algebra transported along `S` satisfies `μ μ* = γ`.
* `IsHaploid`: `Hom(1, X)` is spanned by `η ≠ 0`. `IsFrobeniusForm ε`: the pairing `ε μ` has a
  coevaluation.
* `IsHaploid.unit_comp_conv_ne_zero`: for `T ≠ 0` positive, `(T ⋆ 1) η ≠ 0` on a haploid algebra
  with such a form.

Compositions are in diagram order, so `f ≫ dag f` is the operator `f* f`.

Source: S. Carpi, T. Gaudio, L. Giorgetti and R. Hillier, arXiv:2211.12790, Sections 2 and 3.
-/

open CategoryTheory MonoidalCategory MonObj

namespace QOU.OperatorAlgebra

universe v u

/-- An adjoint on a linear monoidal category, compatible with composition and the tensor product, for
which the associator and the unitors are unitary. -/
class DaggerMonoidal (R : outParam (Type*)) (C : Type u) [CommRing R] [StarRing R] [Category.{v} C]
    [Preadditive C] [Linear R C] [MonoidalCategory C] where
  dag : ∀ {X Y : C}, (X ⟶ Y) → (Y ⟶ X)
  dag_id : ∀ X : C, dag (𝟙 X) = 𝟙 X
  dag_comp : ∀ {X Y Z : C} (f : X ⟶ Y) (g : Y ⟶ Z), dag (f ≫ g) = dag g ≫ dag f
  dag_dag : ∀ {X Y : C} (f : X ⟶ Y), dag (dag f) = f
  dag_add : ∀ {X Y : C} (f g : X ⟶ Y), dag (f + g) = dag f + dag g
  dag_smul : ∀ {X Y : C} (r : R) (f : X ⟶ Y), dag (r • f) = star r • dag f
  dag_tensor : ∀ {X Y X' Y' : C} (f : X ⟶ Y) (g : X' ⟶ Y'), dag (f ⊗ₘ g) = dag f ⊗ₘ dag g
  dag_associator : ∀ X Y Z : C, dag (α_ X Y Z).hom = (α_ X Y Z).inv
  dag_leftUnitor : ∀ X : C, dag (λ_ X).hom = (λ_ X).inv
  dag_rightUnitor : ∀ X : C, dag (ρ_ X).hom = (ρ_ X).inv

open DaggerMonoidal

variable {R : Type*} {C : Type u} [CommRing R] [StarRing R] [Category.{v} C] [Preadditive C]
  [Linear R C] [MonoidalCategory C] [DaggerMonoidal R C]

theorem dag_whiskerRight {X Y : C} (f : X ⟶ Y) (Z : C) : dag (f ▷ Z) = dag f ▷ Z := by
  rw [← tensorHom_id, dag_tensor, dag_id, tensorHom_id]

theorem dag_whiskerLeft (Z : C) {X Y : C} (f : X ⟶ Y) : dag (Z ◁ f) = Z ◁ dag f := by
  rw [← id_tensorHom, dag_tensor, dag_id, id_tensorHom]

variable {X : C} [MonObj X]

/-- The convolution `T ⋆ S = μ (T ⊗ S) μ*`. -/
def conv (T S : X ⟶ X) : X ⟶ X := dag (μ : X ⊗ X ⟶ X) ≫ (T ⊗ₘ S) ≫ μ

theorem conv_assoc (T S R : X ⟶ X) : conv (conv T S) R = conv T (conv S R) := by
  have h1 : dag (μ : X ⊗ X ⟶ X) ≫ dag (μ : X ⊗ X ⟶ X) ▷ X ≫ (α_ X X X).hom =
      dag (μ : X ⊗ X ⟶ X) ≫ X ◁ dag (μ : X ⊗ X ⟶ X) := by
    have := congrArg dag (mul_assoc X)
    simp only [dag_comp, dag_whiskerRight, dag_whiskerLeft, dag_associator, Category.assoc] at this
    rw [reassoc_of% this]; simp
  have e1 : conv (conv T S) R = (dag (μ : X ⊗ X ⟶ X) ≫ dag (μ : X ⊗ X ⟶ X) ▷ X) ≫
      ((T ⊗ₘ S) ⊗ₘ R) ≫ μ ▷ X ≫ μ := by
    simp only [conv, tensorHom_def, comp_whiskerRight, Category.assoc, whisker_exchange_assoc]
  have e2 : conv T (conv S R) = (dag (μ : X ⊗ X ⟶ X) ≫ X ◁ dag (μ : X ⊗ X ⟶ X)) ≫
      (T ⊗ₘ (S ⊗ₘ R)) ≫ X ◁ μ ≫ μ := by
    simp only [conv, tensorHom_def, MonoidalCategory.whiskerLeft_comp, Category.assoc,
      whisker_exchange_assoc]
  rw [e1, e2, ← h1, mul_assoc X]
  simp only [Category.assoc, ← associator_naturality_assoc]

/-- `(η η*) ⋆ 1 = 1`. -/
theorem conv_unit_id : conv (dag (η : 𝟙_ C ⟶ X) ≫ η) (𝟙 X) = 𝟙 X := by
  have h1 : dag (μ : X ⊗ X ⟶ X) ≫ dag (η : 𝟙_ C ⟶ X) ▷ X = (λ_ X).inv := by
    rw [← dag_whiskerRight, ← dag_comp, one_mul, dag_leftUnitor]
  rw [conv, tensorHom_id, comp_whiskerRight, Category.assoc, one_mul, reassoc_of% h1]
  simp

theorem dag_conv (T S : X ⟶ X) : dag (conv T S) = conv (dag T) (dag S) := by
  simp only [conv, dag_comp, dag_dag, dag_tensor, Category.assoc]

/-- The convolution of two squares is a square. -/
theorem conv_sq (g h : X ⟶ X) : conv (g ≫ dag g) (h ≫ dag h) =
    (dag (μ : X ⊗ X ⟶ X) ≫ (g ⊗ₘ h)) ≫ dag (dag (μ : X ⊗ X ⟶ X) ≫ (g ⊗ₘ h)) := by
  simp only [conv, dag_comp, dag_dag, dag_tensor, Category.assoc, ← tensorHom_comp_tensorHom]

/-- A morphism that the pairing `ε μ` kills on the left is zero, by one snake identity. -/
theorem eq_zero_of_pairing [MonoidalPreadditive C] {ε : X ⟶ 𝟙_ C} {i : 𝟙_ C ⟶ X ⊗ X}
    (hi : (ρ_ X).inv ≫ X ◁ i ≫ (α_ X X X).inv ≫ (μ ≫ ε) ▷ X ≫ (λ_ X).hom = 𝟙 X)
    {g : X ⟶ X} (hg : g ▷ X ≫ μ ≫ ε = 0) : g = 0 := by
  have h1 : g ≫ (ρ_ X).inv ≫ X ◁ i ≫ (α_ X X X).inv ≫ (μ ≫ ε) ▷ X ≫ (λ_ X).hom = 0 := by
    calc _ = (ρ_ X).inv ≫ X ◁ i ≫ (α_ X X X).inv ≫ (g ▷ X ≫ μ ≫ ε) ▷ X ≫ (λ_ X).hom := by
          rw [rightUnitor_inv_naturality_assoc, ← whisker_exchange_assoc]
          simp only [comp_whiskerRight, Category.assoc, associator_inv_naturality_left_assoc]
      _ = 0 := by rw [hg]; simp
  rwa [hi, Category.comp_id] at h1

/-- If `T = S²` and `T ⋆ T = γ T`, the multiplication `S⁻¹ μ (S ⊗ S)` satisfies `μ μ* = γ`. -/
theorem special_of_conv {S S' T : X ⟶ X} (hS : dag S = S) (h1 : S ≫ S' = 𝟙 X) (h2 : S' ≫ S = 𝟙 X)
    (hT : S ≫ S = T) {γ : R}
    (hγ : conv T T = γ • T) :
    dag ((S ⊗ₘ S) ≫ μ ≫ S') ≫ (S ⊗ₘ S) ≫ μ ≫ S' = γ • 𝟙 X := by
  have hS' : dag S' = S' := by
    have h3 : dag S' ≫ S = 𝟙 X := by
      have := congrArg dag h1
      rwa [dag_comp, hS, dag_id] at this
    calc dag S' = dag S' ≫ S ≫ S' := by rw [h1, Category.comp_id]
      _ = S' := by rw [reassoc_of% h3]
  calc _ = S' ≫ conv T T ≫ S' := by
        rw [← hT]
        simp only [conv, dag_comp, dag_tensor, hS, hS', Category.assoc,
          ← tensorHom_comp_tensorHom]
    _ = γ • (S' ≫ S ≫ S ≫ S') := by
        rw [hγ, ← hT]; simp only [Linear.smul_comp, Linear.comp_smul, Category.assoc]
    _ = _ := by rw [h1, Category.comp_id, h2]

theorem dag_zero {X Y : C} : dag (0 : X ⟶ Y) = 0 := by
  have := dag_smul (0 : R) (0 : X ⟶ Y)
  simpa using this

section Linear
variable [MonoidalPreadditive C] [MonoidalLinear R C]

omit [MonoidalLinear R C] in
theorem conv_add (T T' S : X ⟶ X) : conv (T + T') S = conv T S + conv T' S := by
  simp only [conv, MonoidalPreadditive.add_tensor, Preadditive.add_comp, Preadditive.comp_add]

theorem conv_smul (r : R) (T S : X ⟶ X) : conv (r • T) S = r • conv T S := by
  simp only [conv, tensorHom_def, MonoidalLinear.smul_whiskerRight, Linear.smul_comp, Linear.comp_smul]

theorem conv_smul_right (r : R) (T S : X ⟶ X) : conv T (r • S) = r • conv T S := by
  simp only [conv, tensorHom_def, MonoidalLinear.whiskerLeft_smul, Linear.smul_comp, Linear.comp_smul]

end Linear

/-- An algebra is haploid if `Hom(1, X)` is spanned by its unit, which is not zero. -/
structure IsHaploid (R : Type*) {C : Type u} [CommRing R] [Category.{v} C] [Preadditive C]
    [Linear R C] [MonoidalCategory C] (X : C) [MonObj X] : Prop where
  unit_ne_zero : (η : 𝟙_ C ⟶ X) ≠ 0
  exists_smul : ∀ f : 𝟙_ C ⟶ X, ∃ r : R, f = r • η

/-- The pairing `ε μ` has a coevaluation `i`, in the form of one snake identity. -/
def IsFrobeniusForm {X : C} [MonObj X] (ε : X ⟶ 𝟙_ C) : Prop :=
  ∃ i : 𝟙_ C ⟶ X ⊗ X,
    (ρ_ X).inv ≫ X ◁ i ≫ (α_ X X X).inv ≫ (μ ≫ ε) ▷ X ≫ (λ_ X).hom = 𝟙 X

/-- On a haploid algebra with a Frobenius form, `T ⋆ 1` does not vanish on the unit when `T = g g*`
is not zero. Otherwise `ε μ (g ⊗ 1) = 0`, because `ε` is a multiple of `η*`. -/
theorem IsHaploid.unit_comp_conv_ne_zero [MonoidalPreadditive C]
    (hC : ∀ {Y Z : C} (f : Y ⟶ Z), f ≫ dag f = 0 → f = 0) (hX : IsHaploid R X)
    {ε : X ⟶ 𝟙_ C} (hε : IsFrobeniusForm ε) {g : X ⟶ X} (hg : g ≠ 0) :
    η ≫ conv (g ≫ dag g) (𝟙 X) ≠ 0 := by
  intro h
  have h1 : (η ≫ dag (μ : X ⊗ X ⟶ X) ≫ g ▷ X) = 0 := by
    refine hC _ ?_
    calc _ = (η ≫ conv (g ≫ dag g) (𝟙 X)) ≫ dag (η : 𝟙_ C ⟶ X) := by
          simp only [conv, tensorHom_id, comp_whiskerRight, dag_comp, dag_dag, dag_whiskerRight,
            Category.assoc]
      _ = 0 := by rw [h, Limits.zero_comp]
  have h2 : dag g ▷ X ≫ μ ≫ dag (η : 𝟙_ C ⟶ X) = 0 := by
    have := congrArg dag h1
    simpa only [dag_comp, dag_dag, dag_whiskerRight, dag_zero, Category.assoc] using this
  obtain ⟨r, hr⟩ := hX.exists_smul (dag ε)
  have h3 : ε = star r • dag (η : 𝟙_ C ⟶ X) := by rw [← dag_dag ε, hr, dag_smul]
  obtain ⟨i, hi⟩ := hε
  have h4 : dag g = 0 := eq_zero_of_pairing hi (by
    rw [h3, Linear.comp_smul, Linear.comp_smul, h2, smul_zero])
  exact hg (by rw [← dag_dag g, h4, dag_zero])

end QOU.OperatorAlgebra
