import MathlibExt.CategoryTheory.ModuleConnection
import Mathlib.Tactic.CategoryTheory.Monoidal.Basic

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The curvature of a module connection is linear over the algebra

Generic braided monoidal category theory, no ring, module, matrix or choice.

`MathlibExt.ModuleConnection` defines a module connection `∇ : E ⟶ E ⊗ Ω` relative to
`d : A ⟶ A ⊗ Ω` by the one-sided Leibniz rule `∇(a·s) = d(a)·s + a·∇(s)`. Here one-forms are
`A`-valued: a form is an element of `A ⊗ Ω`, with `Ω` the object of "constant" one-forms, as
for the left-invariant forms of a Lie group. To square `∇` one needs two-forms and a
differential on one-forms:

* `w : Ω ⊗ Ω ⟶ Ω₂`, the wedge product of constant one-forms;
* `δ : Ω ⟶ Ω₂`, the differential of a constant one-form (the Maurer–Cartan term).

The connection extends to one-forms by the graded Leibniz rule
`∇₁(s ⊗ ω) = ∇(s) ∧ ω + s ⊗ δω` (`extendOne`), and the **curvature** is `F = ∇ ≫ ∇₁`
(`curvature`). For the regular module and `∇ = d`, `∇₁` is the differential `D₁` of `A`-valued
one-forms, and `d ≫ D₁ = 0` says `d² = 0`.

* `curvature_linear`: if `∇` is a module connection relative to `d`, the wedge is
  antisymmetric for the braiding (`β ≫ w = −w`) and `d² = 0`, then `F` is `A`-linear:
  `F(a·s) = a·F(s)`. The two cross terms `d(a)·∇(s)` cancel by antisymmetry, and the
  term `d²(a)·s` vanishes. In a braided category that is not symmetric, `β ≫ w = −w` forces
  `β² ≫ w = w`, so `w` must vanish on the image of `β² − 1`: the hypothesis suits symmetric
  (or super-symmetric) one-forms, and is a real restriction for anyonic ones.
* Forms here are free: `A ⊗ Ω`, with the right action of `A` on forms fixed by the braiding
  (the move `d(a)·s` uses `β_{Ω,E}`). `Ω₂`, `w` and `δ` are free parameters, not tied to
  `∧²_A Ω¹(A)` or to a de Rham differential.
* `curvature_regular_self`: the curvature of `d` itself on the regular module is `d²`, so it
  vanishes when `d² = 0`.

The proof uses only the Leibniz rule, naturality of the braiding, the hexagon identity and
monoidal coherence: no unit or associativity law of `A` or of the action is needed.
-/

set_option autoImplicit false

namespace MathlibExt.ModuleConnection

open CategoryTheory MonoidalCategory

universe u v

variable {C : Type u} [Category.{v} C] [Preadditive C] [MonoidalCategory C]
  [MonoidalPreadditive C] [BraidedCategory C]

variable {A : UnitalAlgebra C} {Ω Ω₂ : C}

/-- The **extension of `∇` to one-forms** by the graded Leibniz rule:
`∇₁(s ⊗ ω) = ∇(s) ∧ ω + s ⊗ δω`. -/
def extendOne (E : LeftModule A) (nabla : E.obj ⟶ E.obj ⊗ Ω) (w : Ω ⊗ Ω ⟶ Ω₂)
    (δ : Ω ⟶ Ω₂) : E.obj ⊗ Ω ⟶ E.obj ⊗ Ω₂ :=
  nabla ▷ Ω ≫ (α_ _ _ _).hom ≫ E.obj ◁ w + E.obj ◁ δ

/-- The **curvature** `F = ∇ ≫ ∇₁ : E ⟶ E ⊗ Ω₂`. -/
def curvature (E : LeftModule A) (nabla : E.obj ⟶ E.obj ⊗ Ω) (w : Ω ⊗ Ω ⟶ Ω₂)
    (δ : Ω ⟶ Ω₂) : E.obj ⟶ E.obj ⊗ Ω₂ :=
  nabla ≫ extendOne E nabla w δ

/-- `A`-linearity of a morphism `f : E ⟶ E ⊗ X`: `f(a·s) = a·f(s)`. -/
def IsLinear (E : LeftModule A) {X : C} (f : E.obj ⟶ E.obj ⊗ X) : Prop :=
  E.act ≫ f = A.obj ◁ f ≫ (α_ _ _ _).inv ≫ E.act ▷ X

omit [BraidedCategory C] in
/-- Whiskering commutes with negation. -/
lemma whiskerLeft_neg' (X : C) {Y Z : C} (f : Y ⟶ Z) : X ◁ (-f) = -(X ◁ f) := by
  rw [eq_neg_iff_add_eq_zero, ← MonoidalPreadditive.whiskerLeft_add, neg_add_cancel,
    MonoidalPreadditive.whiskerLeft_zero]

section Pieces

variable (d : A.obj ⟶ A.obj ⊗ Ω) (E : LeftModule A) (nabla : E.obj ⟶ E.obj ⊗ Ω)
  (w : Ω ⊗ Ω ⟶ Ω₂) (δ : Ω ⟶ Ω₂)

/-- The term `d²(a)·s`: applying `∇₁` to `d(a)·s` leaves `(d ≫ D₁)(a)·s`. -/
lemma dd_term :
    (d ▷ E.obj ≫ (α_ _ _ _).hom ≫ A.obj ◁ (β_ Ω E.obj).hom ≫ (α_ _ _ _).inv) ≫
        leibnizD d E ▷ Ω ≫ (α_ _ _ _).hom ≫ E.obj ◁ w +
      (d ▷ E.obj ≫ (α_ _ _ _).hom ≫ A.obj ◁ (β_ Ω E.obj).hom ≫ (α_ _ _ _).inv) ≫
        E.act ▷ Ω ≫ E.obj ◁ δ =
      (d ≫ extendOne A.regular d w δ) ▷ E.obj ≫ (α_ _ _ _).hom ≫
        A.obj ◁ (β_ Ω₂ E.obj).hom ≫ (α_ _ _ _).inv ≫ E.act ▷ Ω₂ := by
  simp only [extendOne, UnitalAlgebra.regular, Preadditive.comp_add,
    MonoidalPreadditive.add_whiskerRight, Preadditive.add_comp]
  congr 1
  · unfold leibnizD
    calc _ = d ▷ E.obj ⊗≫ (A.obj ◁ (β_ Ω E.obj).hom ≫ d ▷ (E.obj ⊗ Ω)) ⊗≫
          A.obj ◁ (β_ Ω E.obj).hom ▷ Ω ⊗≫ E.act ▷ Ω ▷ Ω ⊗≫ E.obj ◁ w := by monoidal
      _ = d ▷ E.obj ⊗≫ (d ▷ (Ω ⊗ E.obj) ≫ (A.obj ⊗ Ω) ◁ (β_ Ω E.obj).hom) ⊗≫
          A.obj ◁ (β_ Ω E.obj).hom ▷ Ω ⊗≫ E.act ▷ Ω ▷ Ω ⊗≫ E.obj ◁ w := by
        rw [whisker_exchange]
      _ = (d ≫ d ▷ Ω) ▷ E.obj ⊗≫ A.obj ◁ (β_ (Ω ⊗ Ω) E.obj).hom ⊗≫
          (E.act ▷ (Ω ⊗ Ω) ≫ E.obj ◁ w) := by
        rw [BraidedCategory.braiding_tensor_left_hom]
        monoidal
      _ = (d ≫ d ▷ Ω) ▷ E.obj ⊗≫ A.obj ◁ (β_ (Ω ⊗ Ω) E.obj).hom ⊗≫
          ((A.obj ⊗ E.obj) ◁ w ≫ E.act ▷ Ω₂) := by rw [whisker_exchange]
      _ = (d ≫ d ▷ Ω) ▷ E.obj ⊗≫ A.obj ◁ ((β_ (Ω ⊗ Ω) E.obj).hom ≫ E.obj ◁ w) ⊗≫
          E.act ▷ Ω₂ := by monoidal
      _ = (d ≫ d ▷ Ω) ▷ E.obj ⊗≫ A.obj ◁ (w ▷ E.obj ≫ (β_ Ω₂ E.obj).hom) ⊗≫
          E.act ▷ Ω₂ := by rw [BraidedCategory.braiding_naturality_left]
      _ = _ := by monoidal
  · calc _ = (d ▷ E.obj ≫ (α_ _ _ _).hom ≫ A.obj ◁ (β_ Ω E.obj).hom ≫ (α_ _ _ _).inv) ≫
          ((A.obj ⊗ E.obj) ◁ δ ≫ E.act ▷ Ω₂) := by rw [whisker_exchange]
      _ = d ▷ E.obj ⊗≫ A.obj ◁ ((β_ Ω E.obj).hom ≫ E.obj ◁ δ) ⊗≫ E.act ▷ Ω₂ := by
        monoidal
      _ = d ▷ E.obj ⊗≫ A.obj ◁ (δ ▷ E.obj ≫ (β_ Ω₂ E.obj).hom) ⊗≫ E.act ▷ Ω₂ := by
        rw [BraidedCategory.braiding_naturality_left]
      _ = _ := by monoidal

omit [Preadditive C] [MonoidalPreadditive C] in
/-- The cross terms `d(a)·∇(s)`: the one from `a·∇(s)` and the one from `d(a)·s` differ by
the braiding of the two one-forms. -/
lemma cross_term :
    (d ▷ E.obj ≫ (α_ _ _ _).hom ≫ A.obj ◁ (β_ Ω E.obj).hom ≫ (α_ _ _ _).inv) ≫
        leibnizN E nabla ▷ Ω ≫ (α_ _ _ _).hom ≫ E.obj ◁ w =
      (A.obj ◁ nabla ≫ (α_ _ _ _).inv) ≫ leibnizD d E ▷ Ω ≫ (α_ _ _ _).hom ≫
        E.obj ◁ ((β_ Ω Ω).hom ≫ w) := by
  unfold leibnizD leibnizN
  calc _ = d ▷ E.obj ≫ (α_ _ _ _).hom ≫ A.obj ◁ ((β_ Ω E.obj).hom ≫ nabla ▷ Ω) ≫
        (α_ _ _ _).inv ≫ (α_ _ _ _).inv ▷ Ω ≫ (E.act ▷ Ω) ▷ Ω ≫ (α_ _ _ _).hom ≫
        E.obj ◁ w := by monoidal
    _ = d ▷ E.obj ≫ (α_ _ _ _).hom ≫ A.obj ◁ (Ω ◁ nabla ≫ (β_ Ω (E.obj ⊗ Ω)).hom) ≫
        (α_ _ _ _).inv ≫ (α_ _ _ _).inv ▷ Ω ≫ (E.act ▷ Ω) ▷ Ω ≫ (α_ _ _ _).hom ≫
        E.obj ◁ w := by rw [BraidedCategory.braiding_naturality_right]
    _ = (d ▷ E.obj ≫ (A.obj ⊗ Ω) ◁ nabla) ≫ (α_ _ _ _).hom ≫
        A.obj ◁ (β_ Ω (E.obj ⊗ Ω)).hom ≫
        (α_ _ _ _).inv ≫ (α_ _ _ _).inv ▷ Ω ≫ (E.act ▷ Ω) ▷ Ω ≫ (α_ _ _ _).hom ≫
        E.obj ◁ w := by monoidal
    _ = (A.obj ◁ nabla ≫ d ▷ (E.obj ⊗ Ω)) ≫ (α_ _ _ _).hom ≫
        A.obj ◁ (β_ Ω (E.obj ⊗ Ω)).hom ≫
        (α_ _ _ _).inv ≫ (α_ _ _ _).inv ▷ Ω ≫ (E.act ▷ Ω) ▷ Ω ≫ (α_ _ _ _).hom ≫
        E.obj ◁ w := by rw [whisker_exchange]
    _ = A.obj ◁ nabla ≫ (α_ _ _ _).inv ≫
        (d ▷ E.obj ≫ (α_ _ _ _).hom ≫ A.obj ◁ (β_ Ω E.obj).hom ≫ (α_ _ _ _).inv) ▷ Ω ≫
        (α_ _ _ _).hom ≫ ((A.obj ⊗ E.obj) ◁ (β_ Ω Ω).hom ≫ E.act ▷ (Ω ⊗ Ω)) ≫
        E.obj ◁ w := by rw [BraidedCategory.braiding_tensor_right_hom]; monoidal
    _ = A.obj ◁ nabla ≫ (α_ _ _ _).inv ≫
        (d ▷ E.obj ≫ (α_ _ _ _).hom ≫ A.obj ◁ (β_ Ω E.obj).hom ≫ (α_ _ _ _).inv) ▷ Ω ≫
        (α_ _ _ _).hom ≫ (E.act ▷ (Ω ⊗ Ω) ≫ E.obj ◁ (β_ Ω Ω).hom) ≫
        E.obj ◁ w := by rw [whisker_exchange]
    _ = _ := by monoidal

end Pieces

/-- **The curvature of a module connection is `A`-linear**: `F(a·s) = a·F(s)`, provided the
wedge is antisymmetric for the braiding and `d² = 0`. -/
theorem curvature_linear {d : A.obj ⟶ A.obj ⊗ Ω} {E : LeftModule A}
    {nabla : E.obj ⟶ E.obj ⊗ Ω} {w : Ω ⊗ Ω ⟶ Ω₂} {δ : Ω ⟶ Ω₂}
    (hN : IsModuleConnection d E nabla) (hw : (β_ Ω Ω).hom ≫ w = -w)
    (hdd : d ≫ extendOne A.regular d w δ = 0) :
    IsLinear E (curvature E nabla w δ) := by
  -- the two prefixes: `d(a)` with the form moved past `s`, and `a·∇(s)` before acting
  let P := d ▷ E.obj ≫ (α_ _ _ _).hom ≫ A.obj ◁ (β_ Ω E.obj).hom ≫ (α_ _ _ _).inv
  let Q := A.obj ◁ nabla ≫ (α_ _ _ _).inv
  let X := nabla ▷ Ω ≫ (α_ _ _ _).hom ≫ E.obj ◁ w
  let Y := E.obj ◁ δ
  have hX : E.act ▷ Ω ≫ X =
      leibnizD d E ▷ Ω ≫ (α_ _ _ _).hom ≫ E.obj ◁ w +
        leibnizN E nabla ▷ Ω ≫ (α_ _ _ _).hom ≫ E.obj ◁ w := by
    simp only [X]
    rw [← comp_whiskerRight_assoc, hN, MonoidalPreadditive.add_whiskerRight,
      Preadditive.add_comp]
  have eD : leibnizD d E ≫ (X + Y) =
      (P ≫ leibnizD d E ▷ Ω ≫ (α_ _ _ _).hom ≫ E.obj ◁ w + P ≫ E.act ▷ Ω ≫ E.obj ◁ δ) +
        P ≫ leibnizN E nabla ▷ Ω ≫ (α_ _ _ _).hom ≫ E.obj ◁ w := by
    have : leibnizD d E ≫ (X + Y) = P ≫ E.act ▷ Ω ≫ (X + Y) := by
      simp only [leibnizD, P, Category.assoc]
    rw [this, Preadditive.comp_add, hX]
    simp only [Y, Preadditive.comp_add]
    abel
  have eN : leibnizN E nabla ≫ (X + Y) =
      Q ≫ leibnizD d E ▷ Ω ≫ (α_ _ _ _).hom ≫ E.obj ◁ w +
        (Q ≫ leibnizN E nabla ▷ Ω ≫ (α_ _ _ _).hom ≫ E.obj ◁ w +
          Q ≫ E.act ▷ Ω ≫ E.obj ◁ δ) := by
    have : leibnizN E nabla ≫ (X + Y) = Q ≫ E.act ▷ Ω ≫ (X + Y) := by
      simp only [leibnizN, Q, Category.assoc]
    rw [this, Preadditive.comp_add, hX]
    simp only [Y, Preadditive.comp_add]
    abel
  have h3 : P ≫ leibnizD d E ▷ Ω ≫ (α_ _ _ _).hom ≫ E.obj ◁ w +
      P ≫ E.act ▷ Ω ≫ E.obj ◁ δ = 0 := by
    have := dd_term d E w δ
    simp only [Category.assoc] at this
    simp only [P, Category.assoc]
    rw [this, hdd, MonoidalPreadditive.zero_whiskerRight, Limits.zero_comp]
  have h12 : Q ≫ leibnizD d E ▷ Ω ≫ (α_ _ _ _).hom ≫ E.obj ◁ w +
      P ≫ leibnizN E nabla ▷ Ω ≫ (α_ _ _ _).hom ≫ E.obj ◁ w = 0 := by
    have := cross_term d E nabla w
    simp only [P, Q] at this ⊢
    rw [this, hw, whiskerLeft_neg']
    simp only [Preadditive.comp_neg, add_neg_cancel]
  have hNn : Q ≫ leibnizN E nabla ▷ Ω ≫ (α_ _ _ _).hom ≫ E.obj ◁ w =
      A.obj ◁ (nabla ≫ X) ≫ (α_ _ _ _).inv ≫ E.act ▷ Ω₂ := by
    simp only [Q, X, leibnizN]
    calc _ = A.obj ◁ nabla ⊗≫ A.obj ◁ nabla ▷ Ω ⊗≫
          (E.act ▷ (Ω ⊗ Ω) ≫ E.obj ◁ w) := by monoidal
      _ = A.obj ◁ nabla ⊗≫ A.obj ◁ nabla ▷ Ω ⊗≫
          ((A.obj ⊗ E.obj) ◁ w ≫ E.act ▷ Ω₂) := by rw [whisker_exchange]
      _ = _ := by monoidal
  have hNy : Q ≫ E.act ▷ Ω ≫ E.obj ◁ δ = A.obj ◁ (nabla ≫ Y) ≫ (α_ _ _ _).inv ≫ E.act ▷ Ω₂ := by
    simp only [Q, Y]
    rw [← whisker_exchange]
    monoidal
  unfold IsLinear curvature
  change E.act ≫ nabla ≫ (X + Y) = A.obj ◁ (nabla ≫ (X + Y)) ≫ (α_ _ _ _).inv ≫ E.act ▷ Ω₂
  rw [← Category.assoc, hN, Preadditive.add_comp, eD, eN, Preadditive.comp_add,
    MonoidalPreadditive.whiskerLeft_add, Preadditive.add_comp, ← hNn, ← hNy]
  calc _ = (P ≫ leibnizD d E ▷ Ω ≫ (α_ _ _ _).hom ≫ E.obj ◁ w +
          P ≫ E.act ▷ Ω ≫ E.obj ◁ δ) +
        (Q ≫ leibnizD d E ▷ Ω ≫ (α_ _ _ _).hom ≫ E.obj ◁ w +
          P ≫ leibnizN E nabla ▷ Ω ≫ (α_ _ _ _).hom ≫ E.obj ◁ w) +
        (Q ≫ leibnizN E nabla ▷ Ω ≫ (α_ _ _ _).hom ≫ E.obj ◁ w +
          Q ≫ E.act ▷ Ω ≫ E.obj ◁ δ) := by abel
    _ = _ := by rw [h3, h12, zero_add, zero_add]

omit [MonoidalPreadditive C] [BraidedCategory C] in
/-- The curvature of `d` on the regular module is `d ≫ D₁`, so `d² = 0` makes it flat. -/
theorem curvature_regular_self {d : A.obj ⟶ A.obj ⊗ Ω} {w : Ω ⊗ Ω ⟶ Ω₂} {δ : Ω ⟶ Ω₂}
    (hdd : d ≫ extendOne A.regular d w δ = 0) : curvature A.regular d w δ = 0 :=
  hdd

end MathlibExt.ModuleConnection
