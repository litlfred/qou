import MathlibExt.Ribbon
import Mathlib.CategoryTheory.Monoidal.Hopf_

/-!
# The dagger of a Hopf algebra whose antipode squares to the twist

`C` is a balanced braided category, `A` a Hopf algebra in `C` with `S ≫ S = θ_A`, and `t : A ⟶ 𝟙_ C` any functional, such
as the integral. The form is `B(a, b) = t(S(a) b)`, and `x a` is left multiplication by an element `x : 𝟙_ C ⟶ A`.

* `antipode_sq_element`: `S(S(x)) = x` for every element, even where `S ≫ S` is not the identity.
* `adjoint`: `B(x a, b) = B(a, S(x) b)`.
* `dagger_every_item`: all of it, with `x†† = x` and `(x y)† = y† x†` on left multiplications.
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory MonObj HopfObj MathlibExt

namespace QOU.BraidKnot.AntipodeTwistDagger

variable {C : Type*} [Category C] [MonoidalCategory C]

/-- The product of two elements. -/
def mulE {A : C} [MonObj A] (x y : 𝟙_ C ⟶ A) : 𝟙_ C ⟶ A := (λ_ (𝟙_ C)).inv ≫ (x ⊗ₘ y) ≫ μ[A]

/-- Left multiplication by an element. -/
def Lm {A : C} [MonObj A] (x : 𝟙_ C ⟶ A) : A ⟶ A := (λ_ A).inv ≫ (x ▷ A) ≫ μ[A]

/-- Left multiplication is multiplicative; composites are written in diagram order. -/
theorem Lm_mulE {A : C} [MonObj A] (x y : 𝟙_ C ⟶ A) : Lm (mulE x y) = Lm y ≫ Lm x := by
  simp only [Lm, mulE, Category.assoc, comp_whiskerRight, MonObj.mul_assoc, tensorHom_def]
  rw [leftUnitor_inv_naturality_assoc, leftUnitor_inv_naturality_assoc, whisker_exchange_assoc, whisker_exchange_assoc]
  monoidal

/-- Multiplication by an element in the middle: `(a s) b = a (s b)`. -/
theorem mul_elem_mul {A : C} [MonObj A] (s : 𝟙_ C ⟶ A) :
    (((ρ_ A).inv ≫ (A ◁ s) ≫ μ[A]) ▷ A) ≫ μ[A] = (A ◁ Lm s) ≫ μ[A] := by
  simp only [Lm, Category.assoc, comp_whiskerRight, MonObj.mul_assoc, MonoidalCategory.whiskerLeft_comp]
  monoidal

variable [BraidedCategory C] {A : C} [HopfObj A]

/-- The form `B(a, b) = t(S(a) b)`. -/
def form (t : A ⟶ 𝟙_ C) : A ⊗ A ⟶ 𝟙_ C := (𝒮[A] ▷ A) ≫ μ[A] ≫ t

/-- `f† = t(S(f) −)`. -/
def dagE (t : A ⟶ 𝟙_ C) (f : 𝟙_ C ⟶ A) : A ⟶ 𝟙_ C := (λ_ A).inv ≫ ((f ≫ 𝒮[A]) ▷ A) ≫ μ[A] ≫ t

theorem dagE_eq (t : A ⟶ 𝟙_ C) (f : 𝟙_ C ⟶ A) : dagE t f = (λ_ A).inv ≫ (f ▷ A) ≫ form t := by
  simp [dagE, form]

/-- The antipode reverses the product with an element. -/
theorem Lm_antipode (x : 𝟙_ C ⟶ A) : Lm x ≫ 𝒮[A] = 𝒮[A] ≫ (ρ_ A).inv ≫ (A ◁ (x ≫ 𝒮[A])) ≫ μ[A] := by
  simp only [Lm, Category.assoc, HopfObj.mul_antipode, tensorHom_def, whisker_exchange_assoc, comp_whiskerRight]
  rw [← whisker_exchange_assoc, ← whisker_exchange_assoc, ← leftUnitor_inv_naturality_assoc, ← comp_whiskerRight_assoc,
    BraidedCategory.braiding_naturality_left_assoc, braiding_tensorUnit_left, Category.assoc, Iso.inv_hom_id_assoc]

/-- **The adjoint of left multiplication** by `x` is left multiplication by `S(x)`. -/
theorem adjoint (t : A ⟶ 𝟙_ C) (x : 𝟙_ C ⟶ A) : (Lm x ▷ A) ≫ form t = (A ◁ Lm (x ≫ 𝒮[A])) ≫ form t := by
  rw [form, ← Category.assoc, ← comp_whiskerRight, Lm_antipode, comp_whiskerRight, Category.assoc, reassoc_of% (mul_elem_mul (x ≫ 𝒮[A])),
    whisker_exchange_assoc]

/-- **The antipode squares to the identity on elements** when it squares to the twist. -/
theorem antipode_sq_element [BalancedCategory C] (h : 𝒮[A] ≫ 𝒮[A] = BalancedCategory.twist A) (x : 𝟙_ C ⟶ A) :
    (x ≫ 𝒮[A]) ≫ 𝒮[A] = x := by
  rw [Category.assoc, h, ← BalancedCategory.twist_naturality, BalancedCategory.twist_unit, Category.id_comp]

/-- The antipode reverses products of elements. -/
theorem mulE_antipode (x y : 𝟙_ C ⟶ A) : mulE x y ≫ 𝒮[A] = mulE (y ≫ 𝒮[A]) (x ≫ 𝒮[A]) := by
  simp only [mulE, Category.assoc, HopfObj.mul_antipode, tensorHom_comp_tensorHom_assoc]
  rw [BraidedCategory.braiding_naturality_assoc, braiding_tensorUnit_left, Category.assoc, Iso.inv_hom_id_assoc, ← unitors_inv_equal]

/-- **The dagger when the antipode squares to the twist, every item.** -/
theorem dagger_every_item (C : Type*) [Category C] [MonoidalCategory C] [BraidedCategory C] [BalancedCategory C] (A : C)
    [HopfObj A] (h : 𝒮[A] ≫ 𝒮[A] = BalancedCategory.twist A) (t : A ⟶ 𝟙_ C) :
    -- a trivial twist gives an involutive antipode
    (BalancedCategory.twist A = 𝟙 A → 𝒮[A] ≫ 𝒮[A] = 𝟙 A) ∧
    -- on elements the antipode squares to the identity, always
    (∀ x : 𝟙_ C ⟶ A, (x ≫ 𝒮[A]) ≫ 𝒮[A] = x) ∧
    -- `f†` is the form with `f` in the first place
    (∀ f : 𝟙_ C ⟶ A, dagE t f = (λ_ A).inv ≫ (f ▷ A) ≫ form t) ∧
    -- the adjoint of left multiplication by `x` is left multiplication by `S(x)`, and it is the only one when the form separates
    (∀ x : 𝟙_ C ⟶ A, (Lm x ▷ A) ≫ form t = (A ◁ Lm (x ≫ 𝒮[A])) ≫ form t ∧
      ((∀ g g' : A ⟶ A, (A ◁ g) ≫ form t = (A ◁ g') ≫ form t → g = g') →
        ∀ g : A ⟶ A, (Lm x ▷ A) ≫ form t = (A ◁ g) ≫ form t → g = Lm (x ≫ 𝒮[A]))) ∧
    -- `L_x†† = L_x` and `(L_x L_y)† = L_y† L_x†`; composites are written in diagram order
    (∀ x : 𝟙_ C ⟶ A, Lm ((x ≫ 𝒮[A]) ≫ 𝒮[A]) = Lm x) ∧
    (∀ x y : 𝟙_ C ⟶ A, Lm y ≫ Lm x = Lm (mulE x y) ∧
      Lm (mulE x y ≫ 𝒮[A]) = Lm (x ≫ 𝒮[A]) ≫ Lm (y ≫ 𝒮[A])) :=
  ⟨fun e => h.trans e, antipode_sq_element h, dagE_eq t,
    fun x => ⟨adjoint t x, fun hs g hg => hs g _ (hg.symm.trans (adjoint t x))⟩,
    fun x => by rw [antipode_sq_element h], fun x y => ⟨(Lm_mulE x y).symm, by rw [mulE_antipode, Lm_mulE]⟩⟩

end QOU.BraidKnot.AntipodeTwistDagger
