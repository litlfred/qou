import MathlibExt.LabelledDiagram

/-!
# Diagrams with trivial labels

`E` is a braided monoidal category with a turn. If every label is the unit object, with the unit isomorphisms as cups,
caps and coupons, then every diagram is the canonical isomorphism between its ends (`eval_trivial`). So a closed diagram
has the value one (`closed_trivial`).

Reference: V. Turaev, *Quantum invariants of knots and 3-manifolds*, de Gruyter 1994, Chapter I.
-/

set_option autoImplicit false

namespace MathlibExt.LabelledDiagram

open CategoryTheory MonoidalCategory BraidedCategory

universe v u w w'

variable {I : Type w} {J : Ends I → Ends I → Type w'} {E : Type u} [Category.{v} E] [MonoidalCategory E]

variable (I E) in
/-- Every label is the unit object. -/
def trivialStrands : Strands I E where
  V _ := 𝟙_ E
  V' _ := 𝟙_ E

/-- A word of trivial labels is the unit object. -/
def toUnit : ∀ X : Ends I, obj (trivialStrands I E) X ≅ 𝟙_ E
  | .of _ => Iso.refl (𝟙_ E)
  | .dual _ => Iso.refl (𝟙_ E)
  | .unit => Iso.refl (𝟙_ E)
  | .tensor X Y => (toUnit X ⊗ᵢ toUnit Y) ≪≫ λ_ (𝟙_ E)

variable (J E) in
/-- The colouring by the unit object. -/
def trivialColouring : Colouring J (trivialStrands I E) where
  cup _ := (λ_ (𝟙_ E)).inv
  cap _ := (λ_ (𝟙_ E)).hom
  coupon {X Y} _ := (toUnit X).hom ≫ (toUnit Y).inv

section Steps

variable {X Y Z : E}

theorem unit_whiskerLeft (z : Z ⟶ 𝟙_ E) (x : X ⟶ 𝟙_ E) (y : Y ⟶ 𝟙_ E) (f : X ⟶ Y) (h : f ≫ y = x) :
    Z ◁ f ≫ (z ⊗ₘ y) ≫ (λ_ (𝟙_ E)).hom = (z ⊗ₘ x) ≫ (λ_ (𝟙_ E)).hom := by
  rw [← Category.assoc, whiskerLeft_comp_tensorHom, h]

theorem unit_whiskerRight (x : X ⟶ 𝟙_ E) (y : Y ⟶ 𝟙_ E) (z : Z ⟶ 𝟙_ E) (f : X ⟶ Y) (h : f ≫ y = x) :
    f ▷ Z ≫ (y ⊗ₘ z) ≫ (λ_ (𝟙_ E)).hom = (x ⊗ₘ z) ≫ (λ_ (𝟙_ E)).hom := by
  rw [← Category.assoc, whiskerRight_comp_tensorHom, h]

theorem unit_assoc (x : X ⟶ 𝟙_ E) (y : Y ⟶ 𝟙_ E) (z : Z ⟶ 𝟙_ E) :
    (α_ X Y Z).hom ≫ (x ⊗ₘ ((y ⊗ₘ z) ≫ (λ_ (𝟙_ E)).hom)) ≫ (λ_ (𝟙_ E)).hom =
      (((x ⊗ₘ y) ≫ (λ_ (𝟙_ E)).hom) ⊗ₘ z) ≫ (λ_ (𝟙_ E)).hom := by
  have h₁ : ((x ⊗ₘ y) ≫ (λ_ (𝟙_ E)).hom) ⊗ₘ z = ((x ⊗ₘ y) ⊗ₘ z) ≫ (λ_ (𝟙_ E)).hom ▷ 𝟙_ E := by
    rw [tensorHom_comp_whiskerRight]
  have h₂ : x ⊗ₘ ((y ⊗ₘ z) ≫ (λ_ (𝟙_ E)).hom) = (x ⊗ₘ (y ⊗ₘ z)) ≫ 𝟙_ E ◁ (λ_ (𝟙_ E)).hom := by
    rw [tensorHom_comp_whiskerLeft]
  rw [h₁, h₂, Category.assoc, Category.assoc, ← associator_naturality_assoc]
  congr 1
  monoidal

theorem unit_leftUnitor (x : X ⟶ 𝟙_ E) : (λ_ X).hom ≫ x = (𝟙 (𝟙_ E) ⊗ₘ x) ≫ (λ_ (𝟙_ E)).hom := by
  rw [id_tensorHom, leftUnitor_naturality]

theorem unit_rightUnitor (x : X ⟶ 𝟙_ E) : (ρ_ X).hom ≫ x = (x ⊗ₘ 𝟙 (𝟙_ E)) ≫ (λ_ (𝟙_ E)).hom := by
  rw [tensorHom_id, unitors_equal, rightUnitor_naturality]

theorem unit_inv (x : X ⟶ 𝟙_ E) (y : Y ⟶ 𝟙_ E) {f : X ⟶ Y} {g : Y ⟶ X} (h : f ≫ y = x) (h' : g ≫ f = 𝟙 Y) :
    g ≫ x = y := by rw [← h, ← Category.assoc, h', Category.id_comp]

variable [BraidedCategory E]

theorem unit_braid (x : X ⟶ 𝟙_ E) (y : Y ⟶ 𝟙_ E) :
    (β_ X Y).hom ≫ (y ⊗ₘ x) ≫ (λ_ (𝟙_ E)).hom = (x ⊗ₘ y) ≫ (λ_ (𝟙_ E)).hom := by
  rw [← Category.assoc, ← braiding_naturality, Category.assoc, braiding_tensorUnit_left]
  simp [unitors_equal]

theorem unit_twist [BalancedCategory E] (x : X ⟶ 𝟙_ E) : BalancedCategory.twist X ≫ x = x := by
  rw [BalancedCategory.twist_naturality, BalancedCategory.twist_unit, Category.comp_id]

end Steps

variable [BraidedCategory E] [BalancedCategory E]

/-- **A diagram with trivial labels is the canonical isomorphism between its ends.** -/
theorem eval_trivial {X Y : Ends I} (f : Diagram J X Y) :
    f.eval (trivialColouring J E) ≫ (toUnit Y).hom = (toUnit X).hom := by
  induction f with
  | id X => exact Category.id_comp _
  | comp f g hf hg =>
    change (f.eval _ ≫ g.eval _) ≫ _ = _
    rw [Category.assoc, hg, hf]
  | whiskerLeft Z f hf => exact unit_whiskerLeft _ _ _ _ hf
  | whiskerRight f Z hf => exact unit_whiskerRight _ _ _ _ hf
  | assoc X Y Z => exact unit_assoc _ _ _
  | assocInv X Y Z => exact unit_inv _ _ (unit_assoc (toUnit X).hom (toUnit Y).hom (toUnit Z).hom) (Iso.inv_hom_id _)
  | leftUnitor X => exact unit_leftUnitor _
  | leftUnitorInv X => exact unit_inv _ _ (unit_leftUnitor (toUnit X).hom) (Iso.inv_hom_id _)
  | rightUnitor X => exact unit_rightUnitor _
  | rightUnitorInv X => exact unit_inv _ _ (unit_rightUnitor (toUnit X).hom) (Iso.inv_hom_id _)
  | braid X Y => exact unit_braid _ _
  | braidInv X Y => exact unit_inv _ _ (unit_braid (toUnit X).hom (toUnit Y).hom) (Iso.inv_hom_id _)
  | twist X => exact unit_twist _
  | twistInv X => exact unit_inv _ _ (unit_twist (toUnit X).hom) (IsIso.inv_hom_id _)
  | cup i =>
    change (λ_ (𝟙_ E)).inv ≫ (𝟙 (𝟙_ E) ⊗ₘ 𝟙 (𝟙_ E)) ≫ (λ_ (𝟙_ E)).hom = 𝟙 _
    simp
  | cap i =>
    change (λ_ (𝟙_ E)).hom ≫ 𝟙 _ = (𝟙 (𝟙_ E) ⊗ₘ 𝟙 (𝟙_ E)) ≫ (λ_ (𝟙_ E)).hom
    simp
  | @coupon X Y j =>
    change ((toUnit X).hom ≫ (toUnit Y).inv) ≫ (toUnit Y).hom = _
    rw [Category.assoc, Iso.inv_hom_id, Category.comp_id]

/-- **A closed diagram with trivial labels has the value one.** -/
theorem closed_trivial (f : Diagram J .unit .unit) : f.eval (trivialColouring J E) = 𝟙 (𝟙_ E) :=
  (Category.comp_id _).symm.trans (eval_trivial f)

end MathlibExt.LabelledDiagram
