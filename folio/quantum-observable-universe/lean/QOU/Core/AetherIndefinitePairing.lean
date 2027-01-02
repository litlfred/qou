import QOU.Core.AetherPositivityNotForced
import Mathlib.CategoryTheory.Preadditive.Biproducts

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# An aether whose Frobenius pairing is indefinite for either sign of the form

`QOU.Core.AetherPositivityNotForced` shows that `λ` and `-λ` are both Frobenius
forms, so positivity cannot hold for both. That leaves the reading "positive for
a suitable sign". This file closes it, in every braided preadditive monoidal
category in which the biproduct `𝟙 ⊞ 𝟙` exists. `Rep U_q(sl₂)` is one, for every
`q`, unitary or not.

Take `B = 𝟙 ⊞ 𝟙` with inclusions `a₀, a₁` and projections `p₀, p₁`, the product
for which `a₀, a₁` are orthogonal idempotents, the identity as antipode, and
`λ = ε = p₀ - p₁`. The coproduct dual to the product under `λ` sends `a₀` to
`a₀ ⊗ a₀` and `a₁` to `-a₁ ⊗ a₁`. All the axioms of a Frobenius–Hopf aether hold
(`indefAether`). The state `a₀` has pairing `1` and the state `a₁` has pairing
`-1`, so neither `λ` nor `-λ` has a positive pairing (`neither_sign_positive`).

The mechanism: the pairing of a commutative semisimple algebra is diagonal, with
the weights of `λ` on the diagonal, and non-degeneracy asks only that the weights
be units, not that they be positive.
-/

open CategoryTheory MonoidalCategory Limits

universe v u

namespace QOU.IndefinitePairing

variable {C : Type u} [Category.{v} C] [MonoidalCategory C]

section Pieces

variable {B : C}

/-- The product with one idempotent: `x ⊗ y ↦ p(x) p(y) a`. -/
def mulP (p : B ⟶ 𝟙_ C) (a : 𝟙_ C ⟶ B) : B ⊗ B ⟶ B := (p ⊗ₘ p) ≫ (λ_ _).hom ≫ a

/-- The copairing `a ⊗ a`. -/
def coevP (a : 𝟙_ C ⟶ B) : 𝟙_ C ⟶ B ⊗ B := (λ_ _).inv ≫ (a ⊗ₘ a)

/-- The coproduct with one idempotent: `x ↦ p(x) a ⊗ a`. -/
def comulP (p : B ⟶ 𝟙_ C) (a : 𝟙_ C ⟶ B) : B ⟶ B ⊗ B := p ≫ coevP a

variable (p q : B ⟶ 𝟙_ C) (a b : 𝟙_ C ⟶ B)

lemma mulP_comp (f : B ⟶ 𝟙_ C) : mulP p a ≫ f = (p ⊗ₘ p) ≫ (λ_ _).hom ≫ a ≫ f := by
  simp [mulP]

lemma mulP_assoc (h : a ≫ p = 𝟙 _) :
    (mulP p a ▷ B) ≫ mulP p a = (α_ B B B).hom ≫ (B ◁ mulP p a) ≫ mulP p a := by
  have l : (mulP p a ▷ B) ≫ mulP p a =
      ((p ⊗ₘ p) ⊗ₘ p) ≫ ((λ_ (𝟙_ C)).hom ▷ 𝟙_ C) ≫ (λ_ _).hom ≫ a := by
    rw [← tensorHom_id, mulP, tensorHom_comp_tensorHom_assoc]
    simp only [Category.assoc, h, Category.comp_id, Category.id_comp]
    rw [← tensorHom_id, tensorHom_comp_tensorHom_assoc, Category.comp_id]
  have r : (B ◁ mulP p a) ≫ mulP p a =
      (p ⊗ₘ (p ⊗ₘ p)) ≫ (𝟙_ C ◁ (λ_ (𝟙_ C)).hom) ≫ (λ_ _).hom ≫ a := by
    rw [← id_tensorHom, mulP, tensorHom_comp_tensorHom_assoc]
    simp only [Category.assoc, h, Category.comp_id, Category.id_comp]
    rw [← id_tensorHom, tensorHom_comp_tensorHom_assoc, Category.comp_id]
  rw [l, r, ← associator_naturality_assoc]
  congr 1
  monoidal

lemma comulP_assoc (h : a ≫ p = 𝟙 _) :
    comulP p a ≫ (B ◁ comulP p a) = comulP p a ≫ (comulP p a ▷ B) ≫ (α_ B B B).hom := by
  have l : comulP p a ≫ (B ◁ comulP p a) =
      p ≫ (λ_ _).inv ≫ (𝟙_ C ◁ (λ_ (𝟙_ C)).inv) ≫ (a ⊗ₘ (a ⊗ₘ a)) := by
    rw [← id_tensorHom]
    simp only [comulP, coevP, Category.assoc, tensorHom_comp_tensorHom, reassoc_of% h,
      Category.comp_id]
    rw [← id_tensorHom, tensorHom_comp_tensorHom, Category.id_comp]
  have r : comulP p a ≫ (comulP p a ▷ B) =
      p ≫ (λ_ _).inv ≫ ((λ_ (𝟙_ C)).inv ▷ 𝟙_ C) ≫ ((a ⊗ₘ a) ⊗ₘ a) := by
    rw [← tensorHom_id]
    simp only [comulP, coevP, Category.assoc, tensorHom_comp_tensorHom, reassoc_of% h,
      Category.comp_id]
    rw [← tensorHom_id, tensorHom_comp_tensorHom, Category.id_comp]
  rw [l, reassoc_of% r, associator_naturality]
  congr 1
  monoidal

/-- The evaluation with one idempotent: `x ⊗ y ↦ p(x) p(y)`. -/
def evP (p : B ⟶ 𝟙_ C) : B ⊗ B ⟶ 𝟙_ C := (p ⊗ₘ p) ≫ (λ_ _).hom

lemma snakeP_left_aux :
    (ρ_ B).inv ≫ (B ◁ coevP a) ≫ (α_ B B B).inv ≫ (evP p ▷ B) ≫ (λ_ B).hom =
      p ≫ (ρ_ _).inv ≫ (𝟙_ C ◁ ((λ_ _).inv ≫ ((a ≫ p) ⊗ₘ a))) ≫ (α_ _ _ _).inv ≫
        ((λ_ _).hom ▷ B) ≫ (λ_ B).hom := by
  have h : (α_ B B B).inv ≫ (evP p ▷ B) =
      (p ⊗ₘ (p ▷ B)) ≫ (α_ _ _ _).inv ≫ ((λ_ _).hom ▷ B) := by
    rw [evP, comp_whiskerRight, ← tensorHom_id, ← associator_inv_naturality_assoc, tensorHom_id]
  have h' : (B ◁ coevP a) ≫ (p ⊗ₘ (p ▷ B)) =
      (p ▷ 𝟙_ C) ≫ (𝟙_ C ◁ ((λ_ _).inv ≫ ((a ≫ p) ⊗ₘ a))) := by
    have h2 : coevP a ≫ (p ▷ B) = (λ_ _).inv ≫ ((a ≫ p) ⊗ₘ a) := by
      rw [coevP, Category.assoc, ← tensorHom_id, tensorHom_comp_tensorHom, Category.comp_id]
    rw [← id_tensorHom, tensorHom_comp_tensorHom, Category.id_comp, h2, tensorHom_def]
  rw [reassoc_of% h, reassoc_of% h', ← rightUnitor_inv_naturality_assoc]

lemma snakeP_right_aux :
    (λ_ B).inv ≫ (coevP a ▷ B) ≫ (α_ B B B).hom ≫ (B ◁ evP p) ≫ (ρ_ B).hom =
      p ≫ (λ_ _).inv ≫ (((λ_ _).inv ≫ (a ⊗ₘ (a ≫ p))) ▷ 𝟙_ C) ≫ (α_ _ _ _).hom ≫
        (B ◁ (λ_ _).hom) ≫ (ρ_ B).hom := by
  have h : (α_ B B B).hom ≫ (B ◁ evP p) =
      ((B ◁ p) ⊗ₘ p) ≫ (α_ _ _ _).hom ≫ (B ◁ (λ_ _).hom) := by
    rw [evP, MonoidalCategory.whiskerLeft_comp, ← id_tensorHom, ← associator_naturality_assoc,
      id_tensorHom]
  have h' : (coevP a ▷ B) ≫ ((B ◁ p) ⊗ₘ p) =
      (𝟙_ C ◁ p) ≫ (((λ_ _).inv ≫ (a ⊗ₘ (a ≫ p))) ▷ 𝟙_ C) := by
    rw [← tensorHom_id, tensorHom_comp_tensorHom, Category.id_comp, ← id_tensorHom (𝟙_ C) p,
      ← tensorHom_id, tensorHom_comp_tensorHom, Category.comp_id, Category.id_comp, coevP,
      Category.assoc, ← id_tensorHom, tensorHom_comp_tensorHom, Category.comp_id]
  rw [reassoc_of% h, reassoc_of% h', ← leftUnitor_inv_naturality_assoc]

lemma snakeP_left (h : a ≫ p = 𝟙 _) :
    (ρ_ B).inv ≫ (B ◁ coevP a) ≫ (α_ B B B).inv ≫ (evP p ▷ B) ≫ (λ_ B).hom = p ≫ a := by
  rw [snakeP_left_aux, h]
  congr 1
  monoidal

lemma snakeP_right (h : a ≫ p = 𝟙 _) :
    (λ_ B).inv ≫ (coevP a ▷ B) ≫ (α_ B B B).hom ≫ (B ◁ evP p) ≫ (ρ_ B).hom = p ≫ a := by
  rw [snakeP_right_aux, h]
  congr 1
  monoidal

lemma unit_mulP (u : 𝟙_ C ⟶ B) (h : u ≫ p = 𝟙 _) :
    (u ▷ B) ≫ mulP p a = (λ_ B).hom ≫ p ≫ a := by
  rw [mulP, ← tensorHom_id, tensorHom_comp_tensorHom_assoc, h, Category.id_comp, id_tensorHom,
    leftUnitor_naturality_assoc]

/-- Moving a coproduct piece past a product piece. -/
lemma comulP_mulP_aux :
    (comulP p a ▷ B) ≫ (α_ B B B).hom ≫ (B ◁ mulP q b) =
      ((p ≫ (λ_ _).inv) ▷ B) ≫ (α_ _ _ _).hom ≫ (a ⊗ₘ ((a ▷ B) ≫ mulP q b)) := by
  have h1 : (comulP p a ▷ B) = ((p ≫ (λ_ _).inv) ▷ B) ≫ ((a ⊗ₘ a) ⊗ₘ 𝟙 B) := by
    rw [tensorHom_id, ← comp_whiskerRight, comulP, coevP, Category.assoc]
  rw [h1, Category.assoc, associator_naturality_assoc, ← id_tensorHom,
    tensorHom_comp_tensorHom, Category.comp_id, tensorHom_id]

lemma mulP_comulP (h : a ≫ p = 𝟙 _) :
    mulP p a ≫ comulP p a = (comulP p a ▷ B) ≫ (α_ B B B).hom ≫ (B ◁ mulP p a) := by
  have l : mulP p a ≫ comulP p a = (p ⊗ₘ p) ≫ (a ⊗ₘ a) := by
    simp only [mulP, comulP, coevP, Category.assoc, reassoc_of% h, Iso.hom_inv_id_assoc]
  have r : (a ⊗ₘ ((λ_ B).hom ≫ p ≫ a)) = (𝟙_ C ◁ (λ_ B).hom) ≫ (𝟙_ C ◁ p) ≫ (a ⊗ₘ a) := by
    rw [← id_tensorHom, ← id_tensorHom, tensorHom_comp_tensorHom, tensorHom_comp_tensorHom,
      Category.id_comp, Category.id_comp]
  have c : ((p ≫ (λ_ (𝟙_ C)).inv) ▷ B) ≫ (α_ _ _ _).hom ≫ (𝟙_ C ◁ (λ_ B).hom) = p ▷ B := by
    monoidal
  rw [comulP_mulP_aux, unit_mulP p a a h, r, reassoc_of% c, l, tensorHom_def p p,
    Category.assoc]

lemma mulP_braid [BraidedCategory C] : (β_ B B).hom ≫ mulP p a = mulP p a := by
  rw [mulP, ← BraidedCategory.braiding_naturality_assoc, braiding_leftUnitor_assoc,
    unitors_equal]

lemma comulP_braid [BraidedCategory C] : comulP p a ≫ (β_ B B).hom = comulP p a := by
  simp only [comulP, coevP, Category.assoc, BraidedCategory.braiding_naturality]
  rw [leftUnitor_inv_braiding_assoc, unitors_inv_equal]

lemma mulP_unit (u : 𝟙_ C ⟶ B) (h : u ≫ p = 𝟙 _) :
    (B ◁ u) ≫ mulP p a = (ρ_ B).hom ≫ p ≫ a := by
  rw [mulP, ← id_tensorHom, tensorHom_comp_tensorHom_assoc, h, Category.id_comp, tensorHom_id,
    unitors_equal, rightUnitor_naturality_assoc]

lemma comulP_form (f : B ⟶ 𝟙_ C) (h : a ≫ f = 𝟙 _) :
    comulP p a ≫ (f ▷ B) = (p ≫ a) ≫ (λ_ B).inv := by
  simp only [comulP, coevP, Category.assoc, ← tensorHom_id, tensorHom_comp_tensorHom, h,
    Category.comp_id]
  rw [id_tensorHom, leftUnitor_inv_naturality]

lemma form_comulP (f : B ⟶ 𝟙_ C) (h : a ≫ f = 𝟙 _) :
    comulP p a ≫ (B ◁ f) = (p ≫ a) ≫ (ρ_ B).inv := by
  simp only [comulP, coevP, Category.assoc, ← id_tensorHom, tensorHom_comp_tensorHom, h,
    Category.comp_id]
  rw [tensorHom_id, unitors_inv_equal, rightUnitor_inv_naturality]

end Pieces

section Vanishing

variable [Preadditive C] [MonoidalPreadditive C] {B : C}
variable (p q : B ⟶ 𝟙_ C) (a b : 𝟙_ C ⟶ B)

lemma whisker_mulP_zero (h : a ≫ q = 0) : (a ▷ B) ≫ mulP q b = 0 := by
  rw [mulP, ← tensorHom_id, tensorHom_comp_tensorHom_assoc, h]
  simp [tensorHom_def]

lemma mulP_mulP_zero (h : a ≫ q = 0) : (mulP p a ▷ B) ≫ mulP q b = 0 := by
  rw [mulP, comp_whiskerRight, comp_whiskerRight, Category.assoc, Category.assoc,
    whisker_mulP_zero q a b h, comp_zero, comp_zero]

lemma mulP_mulP_zero' (h : a ≫ q = 0) : (B ◁ mulP p a) ≫ mulP q b = 0 := by
  rw [mulP.eq_1 q, ← id_tensorHom, tensorHom_comp_tensorHom_assoc, mulP_comp, h]
  simp [tensorHom_def]

lemma comulP_comulP_zero (h : a ≫ q = 0) : comulP p a ≫ (B ◁ comulP q b) = 0 := by
  rw [comulP, coevP, Category.assoc, Category.assoc, comulP, ← id_tensorHom,
    tensorHom_comp_tensorHom, reassoc_of% h]
  simp [tensorHom_def]

omit [MonoidalPreadditive C] in
lemma comulP_comulP_zero' (h : a ≫ q = 0) : comulP p a ≫ (comulP q b ▷ B) = 0 := by
  rw [comulP, coevP, Category.assoc, Category.assoc, comulP, ← tensorHom_id,
    tensorHom_comp_tensorHom, reassoc_of% h]
  simp [tensorHom_def]

omit [MonoidalPreadditive C] in
lemma mulP_comulP_zero (h : a ≫ q = 0) : mulP p a ≫ comulP q b = 0 := by
  simp only [mulP, comulP, Category.assoc, reassoc_of% h, zero_comp, comp_zero]

lemma comulP_mulP_zero (h : a ≫ q = 0) :
    (comulP p a ▷ B) ≫ (α_ B B B).hom ≫ (B ◁ mulP q b) = 0 := by
  rw [comulP_mulP_aux, whisker_mulP_zero q a b h]
  simp [tensorHom_def]

lemma snakeP_left_zero (h : a ≫ p = 0) :
    (ρ_ B).inv ≫ (B ◁ coevP a) ≫ (α_ B B B).inv ≫ (evP p ▷ B) ≫ (λ_ B).hom = 0 := by
  rw [snakeP_left_aux, h]; simp [tensorHom_def]

lemma snakeP_right_zero (h : a ≫ p = 0) :
    (λ_ B).inv ≫ (coevP a ▷ B) ≫ (α_ B B B).hom ≫ (B ◁ evP p) ≫ (ρ_ B).hom = 0 := by
  rw [snakeP_right_aux, h]; simp [tensorHom_def]

omit [Preadditive C] [MonoidalPreadditive C] in
lemma mulP_evP (h : a ≫ p = 𝟙 _) : mulP p a ≫ p = evP p := by
  rw [mulP_comp, h, Category.comp_id, evP]

omit [MonoidalPreadditive C] in
lemma mulP_evP_zero (h : a ≫ q = 0) : mulP p a ≫ q = 0 := by
  rw [mulP_comp, h, comp_zero, comp_zero]

lemma comulP_form_neg (f : B ⟶ 𝟙_ C) (h : a ≫ f = -𝟙 _) :
    comulP p a ≫ (f ▷ B) = -((p ≫ a) ≫ (λ_ B).inv) := by
  have := comulP_form p a (-f) (by simp [h])
  rw [QOU.FrobeniusHopfData.neg_whiskerRight', Preadditive.comp_neg] at this
  exact neg_eq_iff_eq_neg.mp this

lemma form_comulP_neg (f : B ⟶ 𝟙_ C) (h : a ≫ f = -𝟙 _) :
    comulP p a ≫ (B ◁ f) = -((p ≫ a) ≫ (ρ_ B).inv) := by
  have := form_comulP p a (-f) (by simp [h])
  rw [QOU.FrobeniusHopfData.whiskerLeft_neg', Preadditive.comp_neg] at this
  exact neg_eq_iff_eq_neg.mp this

end Vanishing

section Aether

variable [Preadditive C] [MonoidalPreadditive C] [BraidedCategory C]
  [HasBinaryBiproduct (𝟙_ C) (𝟙_ C)]

variable (C) in
/-- `B = 𝟙 ⊞ 𝟙`. -/
noncomputable abbrev B : C := 𝟙_ C ⊞ 𝟙_ C

/-- The inclusions and projections of the two summands. -/
noncomputable abbrev a₀ : 𝟙_ C ⟶ B C := biprod.inl
@[inherit_doc a₀] noncomputable abbrev a₁ : 𝟙_ C ⟶ B C := biprod.inr
@[inherit_doc a₀] noncomputable abbrev p₀ : B C ⟶ 𝟙_ C := biprod.fst
@[inherit_doc a₀] noncomputable abbrev p₁ : B C ⟶ 𝟙_ C := biprod.snd

omit [MonoidalPreadditive C] [BraidedCategory C] in
lemma h00 : (a₀ : 𝟙_ C ⟶ B C) ≫ p₀ = 𝟙 _ := biprod.inl_fst
omit [MonoidalPreadditive C] [BraidedCategory C] in
lemma h11 : (a₁ : 𝟙_ C ⟶ B C) ≫ p₁ = 𝟙 _ := biprod.inr_snd
omit [MonoidalPreadditive C] [BraidedCategory C] in
lemma h01 : (a₀ : 𝟙_ C ⟶ B C) ≫ p₁ = 0 := biprod.inl_snd
omit [MonoidalPreadditive C] [BraidedCategory C] in
lemma h10 : (a₁ : 𝟙_ C ⟶ B C) ≫ p₀ = 0 := biprod.inr_fst
omit [MonoidalPreadditive C] [BraidedCategory C] in
lemma total : (p₀ : B C ⟶ 𝟙_ C) ≫ a₀ + p₁ ≫ a₁ = 𝟙 _ := biprod.total

/-- The product for which `a₀` and `a₁` are orthogonal idempotents. -/
noncomputable def mulB : B C ⊗ B C ⟶ B C := mulP p₀ a₀ + mulP p₁ a₁
/-- The unit `a₀ + a₁`. -/
noncomputable def unitB : 𝟙_ C ⟶ B C := a₀ + a₁
/-- The form `p₀ - p₁`, which is both the Frobenius form and the counit. -/
noncomputable def formB : B C ⟶ 𝟙_ C := p₀ + -p₁
/-- The coproduct dual to the product under `formB`. -/
noncomputable def comulB : B C ⟶ B C ⊗ B C := comulP p₀ a₀ + -comulP p₁ a₁
/-- The copairing `a₀ ⊗ a₀ - a₁ ⊗ a₁`. -/
noncomputable def coevB : 𝟙_ C ⟶ B C ⊗ B C := coevP a₀ + -coevP a₁

omit [MonoidalPreadditive C] [BraidedCategory C] in
lemma a₀_form : a₀ ≫ (formB : B C ⟶ 𝟙_ C) = 𝟙 _ := by simp [formB]
omit [MonoidalPreadditive C] [BraidedCategory C] in
lemma a₁_form : a₁ ≫ (formB : B C ⟶ 𝟙_ C) = -𝟙 _ := by simp [formB]

omit [MonoidalPreadditive C] [BraidedCategory C] in
lemma mulB_formB : mulB ≫ (formB : B C ⟶ 𝟙_ C) = evP p₀ + -evP p₁ := by
  simp only [mulB, formB, Preadditive.add_comp, Preadditive.comp_add, Preadditive.comp_neg,
    mulP_evP _ _ h00, mulP_evP _ _ h11, mulP_evP_zero _ _ _ h01, mulP_evP_zero _ _ _ h10,
    add_zero, zero_add]

/-- Expand sums and signs. -/
local macro "expand" : tactic => `(tactic| simp only [MonoidalPreadditive.add_whiskerRight,
  MonoidalPreadditive.whiskerLeft_add, QOU.FrobeniusHopfData.neg_whiskerRight',
  QOU.FrobeniusHopfData.whiskerLeft_neg', Preadditive.add_comp, Preadditive.comp_add,
  Preadditive.neg_comp, Preadditive.comp_neg, neg_neg])

variable (C) in
/-- **The aether `𝟙 ⊞ 𝟙` with form `p₀ - p₁`.** -/
noncomputable def indefAether : QOU.FrobeniusHopfData C where
  obj := B C
  mul := mulB
  unit := unitB
  comul := comulB
  counit := formB
  antipode := 𝟙 _
  frobeniusForm := formB
  coevaluation := coevB
  pairing_snake_left := by
    rw [mulB_formB, coevB]
    expand
    rw [snakeP_left _ _ h00, snakeP_left _ _ h11, snakeP_left_zero _ _ h01,
      snakeP_left_zero _ _ h10, ← total]
    abel
  pairing_snake_right := by
    rw [mulB_formB, coevB]
    expand
    rw [snakeP_right _ _ h00, snakeP_right _ _ h11, snakeP_right_zero _ _ h01,
      snakeP_right_zero _ _ h10, ← total]
    abel
  frobenius_relation := by
    simp only [mulB, comulB]
    expand
    rw [mulP_comulP _ _ h00, mulP_comulP _ _ h11, mulP_comulP_zero _ _ _ _ h01,
      mulP_comulP_zero _ _ _ _ h10, comulP_mulP_zero _ _ _ _ h01, comulP_mulP_zero _ _ _ _ h10]
    abel
  one_mul := by
    have h0 : (unitB : 𝟙_ C ⟶ B C) ≫ p₀ = 𝟙 _ := by simp [unitB]
    have h1 : (unitB : 𝟙_ C ⟶ B C) ≫ p₁ = 𝟙 _ := by simp [unitB]
    rw [mulB, Preadditive.comp_add, unit_mulP _ _ _ h0, unit_mulP _ _ _ h1,
      ← Preadditive.comp_add, total, Category.comp_id]
  mul_one := by
    have h0 : (unitB : 𝟙_ C ⟶ B C) ≫ p₀ = 𝟙 _ := by simp [unitB]
    have h1 : (unitB : 𝟙_ C ⟶ B C) ≫ p₁ = 𝟙 _ := by simp [unitB]
    rw [mulB, Preadditive.comp_add, mulP_unit _ _ _ h0, mulP_unit _ _ _ h1,
      ← Preadditive.comp_add, total, Category.comp_id]
  mul_assoc := by
    simp only [mulB]
    expand
    rw [mulP_assoc _ _ h00, mulP_assoc _ _ h11, mulP_mulP_zero _ _ _ _ h01,
      mulP_mulP_zero _ _ _ _ h10, mulP_mulP_zero' _ _ _ _ h01, mulP_mulP_zero' _ _ _ _ h10]
    simp
  counit_comul := by
    rw [comulB, Preadditive.add_comp, Preadditive.neg_comp, comulP_form _ _ _ a₀_form,
      comulP_form_neg _ _ _ a₁_form, neg_neg, ← Preadditive.add_comp, total, Category.id_comp]
  comul_counit := by
    rw [comulB, Preadditive.add_comp, Preadditive.neg_comp, form_comulP _ _ _ a₀_form,
      form_comulP_neg _ _ _ a₁_form, neg_neg, ← Preadditive.add_comp, total, Category.id_comp]
  comul_assoc := by
    simp only [comulB]
    expand
    rw [comulP_assoc _ _ h00, comulP_assoc _ _ h11, comulP_comulP_zero _ _ _ _ h01,
      comulP_comulP_zero _ _ _ _ h10, reassoc_of% (comulP_comulP_zero' p₀ p₁ a₀ a₁ h01),
      reassoc_of% (comulP_comulP_zero' p₁ p₀ a₁ a₀ h10)]
    simp
  antipode_anti_mul := by
    rw [id_tensorHom_id, Category.id_comp, Category.comp_id, mulB, Preadditive.comp_add,
      mulP_braid, mulP_braid]
  antipode_anti_comul := by
    rw [id_tensorHom_id, Category.id_comp, Category.comp_id, comulB, Preadditive.add_comp,
      Preadditive.neg_comp, comulP_braid, comulP_braid]
  antipode_unit := Category.comp_id _
  antipode_counit := Category.id_comp _
  antipode_frobeniusForm := Category.id_comp _

/-- The state `a₀` has pairing `1`. -/
theorem reflected_a₀ : (indefAether C).reflected id a₀ = 𝟙 (𝟙_ C) := by
  change (λ_ (𝟙_ C)).inv ≫ (a₀ ⊗ₘ a₀) ≫ mulB ≫ formB = _
  rw [mulB_formB, Preadditive.comp_add, Preadditive.comp_neg, evP, evP,
    tensorHom_comp_tensorHom_assoc, tensorHom_comp_tensorHom_assoc, h00, h01]
  simp [tensorHom_def]

/-- The state `a₁` has pairing `-1`. -/
theorem reflected_a₁ : (indefAether C).reflected id a₁ = -𝟙 (𝟙_ C) := by
  change (λ_ (𝟙_ C)).inv ≫ (a₁ ⊗ₘ a₁) ≫ mulB ≫ formB = _
  rw [mulB_formB, Preadditive.comp_add, Preadditive.comp_neg, evP, evP,
    tensorHom_comp_tensorHom_assoc, tensorHom_comp_tensorHom_assoc, h10, h11]
  simp [tensorHom_def]

/-- **Neither sign of the form is positive.** For any notion of positive scalar
that excludes `-1`, the pairing of `indefAether C` fails to be positive on the state
`a₁`, and that of `(indefAether C).negForm` fails on the state `a₀`. -/
theorem neither_sign_positive (Pos : ((𝟙_ C) ⟶ (𝟙_ C)) → Prop) (hneg : ¬ Pos (-𝟙 (𝟙_ C))) :
    (¬ ∀ φ, Pos ((indefAether C).reflected id φ)) ∧
      ¬ ∀ φ, Pos ((indefAether C).negForm.reflected id φ) := by
  refine ⟨fun h => hneg ?_, fun h => hneg ?_⟩
  · have := h a₁
    rwa [reflected_a₁] at this
  · have := h a₀
    rwa [QOU.FrobeniusHopfData.reflected_negForm, reflected_a₀] at this

omit [BraidedCategory C] [MonoidalPreadditive C] in
/-- The product of two states of `B`. -/
lemma state_mul (x y : 𝟙_ C ⟶ B C) : (λ_ (𝟙_ C)).inv ≫ (x ⊗ₘ y) ≫ mulB =
    (λ_ (𝟙_ C)).inv ≫ ((x ≫ p₀) ⊗ₘ (y ≫ p₀)) ≫ (λ_ _).hom ≫ a₀ +
      (λ_ (𝟙_ C)).inv ≫ ((x ≫ p₁) ⊗ₘ (y ≫ p₁)) ≫ (λ_ _).hom ≫ a₁ := by
  rw [mulB, Preadditive.comp_add, Preadditive.comp_add, mulP, mulP, tensorHom_comp_tensorHom_assoc,
    tensorHom_comp_tensorHom_assoc]

variable (C) in
/-- **Every item of `prop:unitarity-does-not-fix-frobenius-positivity`.** (1) For every Frobenius–Hopf aether `F`, `F.negForm` has
the same object, product, unit, coproduct, counit and antipode, and the Frobenius form `-λ`. (2) The biproduct `𝟙 ⊞ 𝟙` with the
inclusions `a₀`, `a₁` as orthogonal idempotents, the identity as antipode and the form `p₀ - p₁` is a Frobenius–Hopf aether; the
pairings of `a₀` and `a₁` with themselves are `1` and `-1`, and for the form `-λ` they are `-1` and `1`. So for any notion of positive
scalar that excludes `-1`, neither `λ` nor `-λ` has a positive pairing. -/
theorem unitarity_does_not_fix_positivity_every_item :
    (∀ F : QOU.FrobeniusHopfData C, ∃ (G : QOU.FrobeniusHopfData C) (h : G.obj = F.obj), h ▸ G.mul = F.mul ∧
      h ▸ G.unit = F.unit ∧ h ▸ G.comul = F.comul ∧ h ▸ G.counit = F.counit ∧ h ▸ G.antipode = F.antipode ∧
      h ▸ G.frobeniusForm = -F.frobeniusForm) ∧
    ((indefAether C).obj = (𝟙_ C ⊞ 𝟙_ C) ∧ (indefAether C).antipode = 𝟙 _ ∧
      (indefAether C).frobeniusForm = (p₀ : B C ⟶ 𝟙_ C) - p₁) ∧
    ((λ_ (𝟙_ C)).inv ≫ (a₀ ⊗ₘ a₀) ≫ (indefAether C).mul = a₀ ∧ (λ_ (𝟙_ C)).inv ≫ (a₁ ⊗ₘ a₁) ≫ (indefAether C).mul = a₁ ∧
      (λ_ (𝟙_ C)).inv ≫ (a₀ ⊗ₘ a₁) ≫ (indefAether C).mul = 0 ∧ (λ_ (𝟙_ C)).inv ≫ (a₁ ⊗ₘ a₀) ≫ (indefAether C).mul = 0) ∧
    ((indefAether C).reflected id a₀ = 𝟙 (𝟙_ C) ∧ (indefAether C).reflected id a₁ = -𝟙 (𝟙_ C)) ∧
    ((indefAether C).negForm.reflected id a₀ = -𝟙 (𝟙_ C) ∧ (indefAether C).negForm.reflected id a₁ = 𝟙 (𝟙_ C)) ∧
    ∀ Pos : ((𝟙_ C) ⟶ (𝟙_ C)) → Prop, ¬ Pos (-𝟙 (𝟙_ C)) →
      (¬ ∀ φ, Pos ((indefAether C).reflected id φ)) ∧ ¬ ∀ φ, Pos ((indefAether C).negForm.reflected id φ) := by
  refine ⟨fun F => ⟨F.negForm, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩, ⟨rfl, rfl, (sub_eq_add_neg _ _).symm⟩, ⟨?_, ?_, ?_, ?_⟩,
    ⟨reflected_a₀, reflected_a₁⟩, ⟨?_, ?_⟩, neither_sign_positive⟩
  · exact (state_mul _ _).trans (by rw [h00, h01]; simp [tensorHom_def])
  · exact (state_mul _ _).trans (by rw [h10, h11]; simp [tensorHom_def])
  · exact (state_mul _ _).trans (by rw [h00, h01, h10, h11]; simp [tensorHom_def])
  · exact (state_mul _ _).trans (by rw [h00, h01, h10, h11]; simp [tensorHom_def])
  · rw [QOU.FrobeniusHopfData.reflected_negForm]; exact congrArg Neg.neg reflected_a₀
  · rw [QOU.FrobeniusHopfData.reflected_negForm, ← neg_neg (𝟙 (𝟙_ C))]; exact congrArg Neg.neg reflected_a₁


end Aether

end QOU.IndefinitePairing
