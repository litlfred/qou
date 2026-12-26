import Mathlib.CategoryTheory.Monoidal.Mon_
import Mathlib.CategoryTheory.Monoidal.Rigid.Basic

/-!
# The endomorphism algebra of a rigid object

In a monoidal category, let `X` be an object with a dual `Y`. Then `X ⊗ Y` is an algebra: the product
contracts the inner pair `Y ⊗ X` by the evaluation, and the unit is the coevaluation. For an algebra
`A`, the actions of `A` on `X` correspond bijectively to the algebra maps from `A` to `X ⊗ Y`.

The associators are those of the category. In the category of `G`-graded modules with associator a
3-cocycle `φ`, this is the array algebra of `MathlibExt.TwistedGroupAlgebra.QuasiMatrix`.

Reference: H. Albuquerque, S. Majid, *Quasialgebra structure of the octonions*, section 7,
Proposition 7.2 (arXiv:math/9802116).
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory MonObj

namespace CategoryTheory.ExactPairing

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] (X Y : C) [ExactPairing X Y]

/-- The product of `X ⊗ Y`: contract the inner factors. -/
def endMul : (X ⊗ Y) ⊗ (X ⊗ Y) ⟶ X ⊗ Y :=
  (α_ X Y (X ⊗ Y)).hom ≫ X ◁ (α_ Y X Y).inv ≫ X ◁ ε_ X Y ▷ Y ≫ X ◁ (λ_ Y).hom

theorem endMul_eq : endMul X Y = 𝟙 _ ⊗≫ X ◁ ε_ X Y ▷ Y ⊗≫ 𝟙 _ := by
  unfold endMul
  monoidal

theorem coevaluation_whiskerRight_endMul : η_ X Y ▷ (X ⊗ Y) ≫ endMul X Y = (λ_ (X ⊗ Y)).hom := by
  calc _ = 𝟙 _ ⊗≫ (η_ X Y ▷ X ⊗≫ X ◁ ε_ X Y) ▷ Y ⊗≫ 𝟙 _ := by rw [endMul_eq]; monoidal
    _ = _ := by rw [evaluation_coevaluation'']; monoidal

theorem whiskerLeft_coevaluation_endMul : (X ⊗ Y) ◁ η_ X Y ≫ endMul X Y = (ρ_ (X ⊗ Y)).hom := by
  calc _ = 𝟙 _ ⊗≫ X ◁ (Y ◁ η_ X Y ⊗≫ ε_ X Y ▷ Y) ⊗≫ 𝟙 _ := by rw [endMul_eq]; monoidal
    _ = _ := by rw [coevaluation_evaluation'']; monoidal

theorem endMul_assoc : endMul X Y ▷ (X ⊗ Y) ≫ endMul X Y =
    (α_ (X ⊗ Y) (X ⊗ Y) (X ⊗ Y)).hom ≫ (X ⊗ Y) ◁ endMul X Y ≫ endMul X Y := by
  calc _ = 𝟙 _ ⊗≫ X ◁ (ε_ X Y ▷ (Y ⊗ X) ≫ 𝟙_ C ◁ ε_ X Y) ▷ Y ⊗≫ 𝟙 _ := by rw [endMul_eq]; monoidal
    _ = 𝟙 _ ⊗≫ X ◁ ((Y ⊗ X) ◁ ε_ X Y ≫ ε_ X Y ▷ 𝟙_ C) ▷ Y ⊗≫ 𝟙 _ := by rw [whisker_exchange]
    _ = _ := by rw [endMul_eq]; monoidal

/-- **Albuquerque–Majid, Proposition 7.2**, first part, in any monoidal category: `X ⊗ Y` is an
algebra when `Y` is a dual of `X`.

Cited result: arxiv-math-9802116v1#proposition:7.2 -/
abbrev endMonObj : MonObj (X ⊗ Y) where
  one := η_ X Y
  mul := endMul X Y
  one_mul := coevaluation_whiskerRight_endMul X Y
  mul_one := whiskerLeft_coevaluation_endMul X Y
  mul_assoc := endMul_assoc X Y

/-- An action of an algebra `A` on `X`. -/
@[ext] structure Act (A X : C) [MonObj A] where
  /-- The action map. -/
  act : A ⊗ X ⟶ X
  one_act : η[A] ▷ X ≫ act = (λ_ X).hom
  mul_act : μ[A] ▷ X ≫ act = (α_ A A X).hom ≫ A ◁ act ≫ act

/-- An algebra map from `A` to `X ⊗ Y`. -/
@[ext] structure Rep (A X Y : C) [ExactPairing X Y] [MonObj A] where
  /-- The map. -/
  hom : A ⟶ X ⊗ Y
  one_hom : η[A] ≫ hom = η_ X Y
  mul_hom : μ[A] ≫ hom = (hom ⊗ₘ hom) ≫ endMul X Y

variable {X Y} {A : C} [MonObj A]

/-- The map `A ⊗ X ⟶ X` of a map `A ⟶ X ⊗ Y`: `(id ⊗ ev) ∘ Φ ∘ (f ⊗ id)`. -/
def contract {A : C} (f : A ⟶ X ⊗ Y) : A ⊗ X ⟶ X := (tensorRightHomEquiv A X Y X).symm f

theorem contract_eq {A : C} (f : A ⟶ X ⊗ Y) : contract f = f ▷ X ⊗≫ X ◁ ε_ X Y ⊗≫ 𝟙 _ := by
  change f ▷ X ≫ (α_ X Y X).hom ≫ X ◁ ε_ X Y ≫ (ρ_ X).hom = _
  monoidal

omit [MonObj A] in
/-- Contraction turns the product of `X ⊗ Y` into composition. -/
theorem contract_mul (f : A ⟶ X ⊗ Y) :
    contract ((f ⊗ₘ f) ≫ endMul X Y) = (α_ A A X).hom ≫ A ◁ contract f ≫ contract f := by
  calc _ = 𝟙 _ ⊗≫ (f ▷ A ≫ (X ⊗ Y) ◁ f) ▷ X ⊗≫
          X ◁ (ε_ X Y ▷ (Y ⊗ X) ≫ 𝟙_ C ◁ ε_ X Y) ⊗≫ 𝟙 _ := by
            rw [contract_eq, endMul_eq, tensorHom_def]; monoidal
      _ = 𝟙 _ ⊗≫ (A ◁ f ≫ f ▷ (X ⊗ Y)) ▷ X ⊗≫
          X ◁ ((Y ⊗ X) ◁ ε_ X Y ≫ ε_ X Y ▷ 𝟙_ C) ⊗≫ 𝟙 _ := by
            rw [whisker_exchange, whisker_exchange]
      _ = 𝟙 _ ⊗≫ A ◁ f ▷ X ⊗≫ (f ▷ (X ⊗ (Y ⊗ X)) ≫ (X ⊗ Y) ◁ (X ◁ ε_ X Y)) ⊗≫
          X ◁ ε_ X Y ⊗≫ 𝟙 _ := by monoidal
      _ = _ := by rw [← whisker_exchange, contract_eq]; monoidal

theorem contract_coevaluation : contract (η_ X Y) = (λ_ X).hom := by
  rw [contract_eq]
  calc _ = (η_ X Y ▷ X ⊗≫ X ◁ ε_ X Y) ⊗≫ 𝟙 _ := by monoidal
    _ = _ := by rw [evaluation_coevaluation'']; monoidal

theorem contract_comp {A B : C} (g : B ⟶ A) (f : A ⟶ X ⊗ Y) :
    contract (g ≫ f) = g ▷ X ≫ contract f := by
  rw [contract_eq, contract_eq]
  monoidal

theorem contract_injective {A : C} :
    Function.Injective (contract : (A ⟶ X ⊗ Y) → (A ⊗ X ⟶ X)) :=
  (tensorRightHomEquiv A X Y X).symm.injective

/-- The algebra map of an action: `ρ = (▷ ⊗ id) ∘ Φ ∘ (id ⊗ coev)`. -/
def Act.toRep (a : Act A X) : Rep A X Y :=
  have h : contract (tensorRightHomEquiv A X Y X a.act) = a.act := Equiv.symm_apply_apply _ _
  { hom := tensorRightHomEquiv A X Y X a.act
    one_hom := contract_injective (by rw [contract_comp, h, a.one_act, contract_coevaluation])
    mul_hom := contract_injective (by rw [contract_comp, contract_mul, h, a.mul_act]) }

theorem Act.toRep_hom (a : Act A X) :
    (a.toRep : Rep A X Y).hom = (ρ_ A).inv ≫ A ◁ η_ X Y ≫ (α_ A X Y).inv ≫ a.act ▷ Y := rfl

/-- The action of an algebra map: `▷ = (id ⊗ ev) ∘ Φ ∘ (ρ ⊗ id)`. -/
def Rep.toAct (r : Rep A X Y) : Act A X where
  act := contract r.hom
  one_act := by rw [← contract_comp, r.one_hom, contract_coevaluation]
  mul_act := by rw [← contract_comp, r.mul_hom, contract_mul]

theorem Rep.toAct_act (r : Rep A X Y) :
    r.toAct.act = r.hom ▷ X ≫ (α_ X Y X).hom ≫ X ◁ ε_ X Y ≫ (ρ_ X).hom := rfl

/-- **Albuquerque–Majid, Proposition 7.2**, second part, in any monoidal category: the actions of an
algebra `A` on `X` correspond bijectively to the algebra maps `A ⟶ X ⊗ Y`.

Cited result: arxiv-math-9802116v1#proposition:7.2 -/
def actEquivRep : Act A X ≃ Rep A X Y where
  toFun := Act.toRep
  invFun := Rep.toAct
  left_inv a := by
    ext
    exact Equiv.symm_apply_apply (tensorRightHomEquiv A X Y X) a.act
  right_inv r := by
    ext
    exact Equiv.apply_symm_apply (tensorRightHomEquiv A X Y X) r.hom

end CategoryTheory.ExactPairing
