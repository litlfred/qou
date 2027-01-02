import MathlibContrib.CategoryTheory.Monoidal.Ribbon

/-!
# Diagrams with labelled strands, and the closure of a product

`C` and `D` are braided monoidal categories with a turn, and `F : C × D ⥤ E` is a monoidal functor to a third one that
carries the pair of crossings to the crossing and the pair of turns to the turn. So `F (X, Y)` is an object that carries
`X` and `Y` side by side, and the two sides cross each other trivially.

* `LabelledDiagram.Diagram`: diagrams made of crossings, turns, cups, caps and coupons, on strands labelled in a set `I`.
* `LabelledDiagram.Colouring`: an object, a dual object, a cup and a cap for each label, and a morphism for each coupon.
  Duals are chosen for the labels only, so the category need not be rigid.
* `LabelledDiagram.eval_box`: **the value of a diagram with labels `X ⊠ Y` is the product of its two values**, one with
  the labels `X` and one with the labels `Y`. The labels may differ from strand to strand, and one side may be the unit.
* `LabelledDiagram.closed_box`: for a closed diagram this is an equality of endomorphisms of the unit.
* `LabelledDiagram.Diagram.closure`: the closure of a word on a list of labelled strands, as a closed diagram.
* `LabelledDiagram.eval_box_congr`: relations between diagrams pass to the labels `X ⊠ Y`.

The corpus's `RibbonGraph.Diagram` colours strands by all objects of a rigid category. Here only the labels have duals.

Reference: V. Turaev, *Quantum invariants of knots and 3-manifolds*, de Gruyter 1994, Chapter I.
-/

set_option autoImplicit false

namespace MathlibExt.LabelledDiagram

open CategoryTheory MonoidalCategory BraidedCategory Functor.LaxMonoidal Functor.OplaxMonoidal Functor.Monoidal
open scoped Prod

universe v₁ v₂ v₃ u₁ u₂ u₃ w w'

/-- The ends of a diagram: words in the labels and their duals. -/
inductive Ends (I : Type w) : Type w
  | of (i : I) : Ends I
  | dual (i : I) : Ends I
  | unit : Ends I
  | tensor (X Y : Ends I) : Ends I

/-- Diagrams on strands labelled in `I`, with coupons in `J`, sliced into elementary pieces. -/
inductive Diagram {I : Type w} (J : Ends I → Ends I → Type w') : Ends I → Ends I → Type (max w w')
  | id (X : Ends I) : Diagram J X X
  | comp {X Y Z : Ends I} (f : Diagram J X Y) (g : Diagram J Y Z) : Diagram J X Z
  | whiskerLeft (Z : Ends I) {X Y : Ends I} (f : Diagram J X Y) : Diagram J (.tensor Z X) (.tensor Z Y)
  | whiskerRight {X Y : Ends I} (f : Diagram J X Y) (Z : Ends I) : Diagram J (.tensor X Z) (.tensor Y Z)
  | assoc (X Y Z : Ends I) : Diagram J (.tensor (.tensor X Y) Z) (.tensor X (.tensor Y Z))
  | assocInv (X Y Z : Ends I) : Diagram J (.tensor X (.tensor Y Z)) (.tensor (.tensor X Y) Z)
  | leftUnitor (X : Ends I) : Diagram J (.tensor .unit X) X
  | leftUnitorInv (X : Ends I) : Diagram J X (.tensor .unit X)
  | rightUnitor (X : Ends I) : Diagram J (.tensor X .unit) X
  | rightUnitorInv (X : Ends I) : Diagram J X (.tensor X .unit)
  | braid (X Y : Ends I) : Diagram J (.tensor X Y) (.tensor Y X)
  | braidInv (X Y : Ends I) : Diagram J (.tensor Y X) (.tensor X Y)
  | twist (X : Ends I) : Diagram J X X
  | twistInv (X : Ends I) : Diagram J X X
  | cup (i : I) : Diagram J .unit (.tensor (.of i) (.dual i))
  | cap (i : I) : Diagram J (.tensor (.dual i) (.of i)) .unit
  | coupon {X Y : Ends I} (j : J X Y) : Diagram J X Y

/-! ### Closures of words -/

section Closure

variable {I : Type w} {J : Ends I → Ends I → Type w'}

/-- Strands side by side with the labels of a list. -/
def strands : List I → Ends I
  | [] => .unit
  | i :: L => .tensor (.of i) (strands L)

/-- The dual strands, in the opposite order. -/
def costrands : List I → Ends I
  | [] => .unit
  | i :: L => .tensor (costrands L) (.dual i)

/-- The nested cups of a list of labels. -/
def Diagram.cups : ∀ L : List I, Diagram J .unit (.tensor (strands L) (costrands L))
  | [] => .leftUnitorInv .unit
  | i :: L => ((Diagram.cup i).comp (((Diagram.leftUnitorInv (.dual i)).comp ((((Diagram.cups L).whiskerRight (.dual i)).comp
      (.assoc _ _ _)))).whiskerLeft (.of i))).comp (.assocInv _ _ _)

/-- The nested caps of a list of labels. -/
def Diagram.caps : ∀ L : List I, Diagram J (.tensor (costrands L) (strands L)) .unit
  | [] => .leftUnitor .unit
  | i :: L => ((Diagram.assoc _ _ _).comp ((((Diagram.assocInv _ _ _).comp ((Diagram.cap i).whiskerRight (strands L))).comp
      (.leftUnitor _)).whiskerLeft (costrands L))).comp (Diagram.caps L)

/-- **The closure of a word on labelled strands**, for example of a coloured braid whose permutation respects the
labels. The turn makes it the quantum trace. -/
def Diagram.closure {L : List I} (f : Diagram J (strands L) (strands L)) : Diagram J .unit .unit :=
  (Diagram.cups L).comp ((((f.comp (.twist _)).whiskerRight (costrands L)).comp (.braid _ _)).comp (Diagram.caps L))

end Closure

section Value

/-- The objects of the labels and the chosen dual objects. -/
structure Strands (I : Type w) (C : Type u₁) where
  /-- The object of a label. -/
  V : I → C
  /-- The dual object of a label. -/
  V' : I → C

variable {I : Type w} {C : Type u₁} [Category.{v₁} C] [MonoidalCategory C]

/-- The object of a word. -/
def obj (S : Strands I C) : Ends I → C
  | .of i => S.V i
  | .dual i => S.V' i
  | .unit => 𝟙_ C
  | .tensor X Y => obj S X ⊗ obj S Y

/-- A colouring: the cups, caps and coupons. -/
structure Colouring (J : Ends I → Ends I → Type w') (S : Strands I C) where
  /-- The cup of a label. -/
  cup : ∀ i, 𝟙_ C ⟶ S.V i ⊗ S.V' i
  /-- The cap of a label. -/
  cap : ∀ i, S.V' i ⊗ S.V i ⟶ 𝟙_ C
  /-- The morphism of a coupon. -/
  coupon : ∀ {X Y : Ends I}, J X Y → (obj S X ⟶ obj S Y)

/-- The value of a diagram. -/
noncomputable def Diagram.eval [BraidedCategory C] [BalancedCategory C] {J : Ends I → Ends I → Type w'}
    {S : Strands I C} (c : Colouring J S) : ∀ {X Y : Ends I}, Diagram J X Y → (obj S X ⟶ obj S Y)
  | _, _, .id _ => 𝟙 _
  | _, _, .comp f g => f.eval c ≫ g.eval c
  | _, _, .whiskerLeft Z f => obj S Z ◁ f.eval c
  | _, _, .whiskerRight f Z => f.eval c ▷ obj S Z
  | _, _, .assoc _ _ _ => (α_ _ _ _).hom
  | _, _, .assocInv _ _ _ => (α_ _ _ _).inv
  | _, _, .leftUnitor _ => (λ_ _).hom
  | _, _, .leftUnitorInv _ => (λ_ _).inv
  | _, _, .rightUnitor _ => (ρ_ _).hom
  | _, _, .rightUnitorInv _ => (ρ_ _).inv
  | _, _, .braid _ _ => (β_ _ _).hom
  | _, _, .braidInv _ _ => (β_ _ _).inv
  | _, _, .twist X => BalancedCategory.twist (obj S X)
  | _, _, .twistInv X => inv (BalancedCategory.twist (obj S X))
  | _, _, .cup i => c.cup i
  | _, _, .cap i => c.cap i
  | _, _, .coupon j => c.coupon j

end Value

/-! ### Squares over a monoidal functor -/

section Square

variable {A : Type u₁} [Category.{v₁} A] [MonoidalCategory A] {E : Type u₃} [Category.{v₃} E] [MonoidalCategory E]
  (F : A ⥤ E) [F.Monoidal] {P Q T : A} {X Y Z : E}

theorem square_whiskerLeft (z : Z ⟶ F.obj T) (x : X ⟶ F.obj P) (y : Y ⟶ F.obj Q) (f' : X ⟶ Y) (f : P ⟶ Q)
    (h : f' ≫ y = x ≫ F.map f) : Z ◁ f' ≫ (z ⊗ₘ y) ≫ μ F T Q = ((z ⊗ₘ x) ≫ μ F T P) ≫ F.map (T ◁ f) := by
  rw [Category.assoc, ← μ_natural_right, ← Category.assoc, ← Category.assoc, whiskerLeft_comp_tensorHom, h,
    tensorHom_comp_whiskerLeft]

theorem square_whiskerRight (x : X ⟶ F.obj P) (y : Y ⟶ F.obj Q) (z : Z ⟶ F.obj T) (f' : X ⟶ Y) (f : P ⟶ Q)
    (h : f' ≫ y = x ≫ F.map f) : f' ▷ Z ≫ (y ⊗ₘ z) ≫ μ F Q T = ((x ⊗ₘ z) ≫ μ F P T) ≫ F.map (f ▷ T) := by
  rw [Category.assoc, ← μ_natural_left, ← Category.assoc, ← Category.assoc, whiskerRight_comp_tensorHom, h,
    tensorHom_comp_whiskerRight]

theorem square_assoc (x : X ⟶ F.obj P) (y : Y ⟶ F.obj Q) (z : Z ⟶ F.obj T) :
    (α_ X Y Z).hom ≫ (x ⊗ₘ ((y ⊗ₘ z) ≫ μ F Q T)) ≫ μ F P (Q ⊗ T) =
      ((((x ⊗ₘ y) ≫ μ F P Q) ⊗ₘ z) ≫ μ F (P ⊗ Q) T) ≫ F.map (α_ P Q T).hom := by
  have h₁ : ((x ⊗ₘ y) ≫ μ F P Q) ⊗ₘ z = ((x ⊗ₘ y) ⊗ₘ z) ≫ μ F P Q ▷ F.obj T := by
    rw [tensorHom_comp_whiskerRight]
  have h₂ : x ⊗ₘ ((y ⊗ₘ z) ≫ μ F Q T) = (x ⊗ₘ (y ⊗ₘ z)) ≫ F.obj P ◁ μ F Q T := by
    rw [tensorHom_comp_whiskerLeft]
  rw [h₁, h₂, Category.assoc, Category.assoc, Category.assoc, Functor.LaxMonoidal.associativity, associator_naturality_assoc]

theorem square_leftUnitor (x : X ⟶ F.obj P) :
    (λ_ X).hom ≫ x = ((ε F ⊗ₘ x) ≫ μ F (𝟙_ A) P) ≫ F.map (λ_ P).hom := by
  rw [ε_tensorHom_comp_μ]
  simp

theorem square_rightUnitor (x : X ⟶ F.obj P) :
    (ρ_ X).hom ≫ x = ((x ⊗ₘ ε F) ≫ μ F P (𝟙_ A)) ≫ F.map (ρ_ P).hom := by
  rw [tensorHom_ε_comp_μ]
  simp

omit [MonoidalCategory A] [MonoidalCategory E] [F.Monoidal] in
/-- The square of an inverse. -/
theorem square_inv (x : X ⟶ F.obj P) (y : Y ⟶ F.obj Q) {f' : X ⟶ Y} {f : P ⟶ Q} {g' : Y ⟶ X} {g : Q ⟶ P}
    (h : f' ≫ y = x ≫ F.map f) (h' : g' ≫ f' = 𝟙 Y) (hg : f ≫ g = 𝟙 P) : g' ≫ x = y ≫ F.map g := by
  have e : x = f' ≫ y ≫ F.map g := by rw [← Category.assoc, h, Category.assoc, ← F.map_comp, hg, F.map_id, Category.comp_id]
  rw [e, ← Category.assoc, h', Category.id_comp]

theorem square_cup (f : 𝟙_ A ⟶ P ⊗ Q) :
    (ε F ≫ F.map f ≫ δ F P Q) ≫ (𝟙 (F.obj P) ⊗ₘ 𝟙 (F.obj Q)) ≫ μ F P Q = ε F ≫ F.map f := by
  simp

theorem square_cap (f : P ⊗ Q ⟶ 𝟙_ A) :
    (μ F P Q ≫ F.map f ≫ η F) ≫ ε F = ((𝟙 (F.obj P) ⊗ₘ 𝟙 (F.obj Q)) ≫ μ F P Q) ≫ F.map f := by
  simp

theorem square_closed (f' : 𝟙_ E ⟶ 𝟙_ E) (f : 𝟙_ A ⟶ 𝟙_ A) (h : f' ≫ ε F = ε F ≫ F.map f) :
    f' = ε F ≫ F.map f ≫ η F := by
  rw [← Category.assoc, ← h, Category.assoc, ε_η, Category.comp_id]

end Square

/-! ### The product -/

section Box

variable {I : Type w} {J : Ends I → Ends I → Type w'} {C : Type u₁} [Category.{v₁} C] [MonoidalCategory C]
  {D : Type u₂} [Category.{v₂} D] [MonoidalCategory D] {E : Type u₃} [Category.{v₃} E] [MonoidalCategory E]
  (F : C × D ⥤ E)

/-- The labels `X ⊠ Y`. -/
def Strands.box (S : Strands I C) (T : Strands I D) : Strands I E where
  V i := F.obj (S.V i, T.V i)
  V' i := F.obj (S.V' i, T.V' i)

variable [F.Monoidal]

/-- The word of the objects `X ⊠ Y` is the product of the word of the `X` and the word of the `Y`. -/
noncomputable def objBox (S : Strands I C) (T : Strands I D) :
    ∀ X : Ends I, obj (S.box F T) X ≅ F.obj (obj S X, obj T X)
  | .of i => Iso.refl (F.obj (S.V i, T.V i))
  | .dual i => Iso.refl (F.obj (S.V' i, T.V' i))
  | .unit => εIso F
  | .tensor X Y => (objBox S T X ⊗ᵢ objBox S T Y) ≪≫ μIso F (obj S X, obj T X) (obj S Y, obj T Y)

variable {S : Strands I C} {T : Strands I D}

/-- The colouring by the labels `X ⊠ Y`. -/
noncomputable def Colouring.box (c : Colouring J S) (d : Colouring J T) : Colouring J (S.box F T) where
  cup i := ε F ≫ F.map (c.cup i ×ₘ d.cup i) ≫ δ F (S.V i, T.V i) (S.V' i, T.V' i)
  cap i := μ F (S.V' i, T.V' i) (S.V i, T.V i) ≫ F.map (c.cap i ×ₘ d.cap i) ≫ η F
  coupon {X Y} j := (objBox F S T X).hom ≫ F.map (c.coupon j ×ₘ d.coupon j) ≫ (objBox F S T Y).inv

variable [BraidedCategory C] [BalancedCategory C] [BraidedCategory D] [BalancedCategory D] [BraidedCategory E]
  [BalancedCategory E]

/-- `F` carries the two crossings and the two turns to the crossing and the turn. -/
structure Respects : Prop where
  braid : ∀ (X X' : C) (Y Y' : D), μ F (X, Y) (X', Y') ≫ F.map ((β_ X X').hom ×ₘ (β_ Y Y').hom) =
    (β_ (F.obj (X, Y)) (F.obj (X', Y'))).hom ≫ μ F (X', Y') (X, Y)
  twist : ∀ (X : C) (Y : D), F.map (BalancedCategory.twist X ×ₘ BalancedCategory.twist Y) =
    BalancedCategory.twist (F.obj (X, Y))

variable {F}

theorem Respects.square_braid (hF : Respects F) {P P' : C} {Q Q' : D} {X Y : E} (x : X ⟶ F.obj (P, Q))
    (y : Y ⟶ F.obj (P', Q')) : (β_ X Y).hom ≫ (y ⊗ₘ x) ≫ μ F (P', Q') (P, Q) =
      ((x ⊗ₘ y) ≫ μ F (P, Q) (P', Q')) ≫ F.map ((β_ P P').hom ×ₘ (β_ Q Q').hom) := by
  rw [Category.assoc, hF.braid, ← Category.assoc, ← Category.assoc, braiding_naturality]

theorem Respects.square_twist (hF : Respects F) {P : C} {Q : D} {X : E} (x : X ⟶ F.obj (P, Q)) :
    BalancedCategory.twist X ≫ x = x ≫ F.map (BalancedCategory.twist P ×ₘ BalancedCategory.twist Q) := by
  rw [hF.twist, BalancedCategory.twist_naturality]

/-- **The value of a diagram with labels `X ⊠ Y` is the product of its values with the labels `X` and `Y`.** -/
theorem eval_box (hF : Respects F) (c : Colouring J S) (d : Colouring J T) {X Y : Ends I} (f : Diagram J X Y) :
    f.eval (c.box F d) ≫ (objBox F S T Y).hom = (objBox F S T X).hom ≫ F.map (f.eval c ×ₘ f.eval d) := by
  induction f with
  | id X => exact (Category.id_comp _).trans ((Category.comp_id _).symm.trans (congrArg _ (F.map_id _).symm))
  | comp f g hf hg =>
    change (f.eval _ ≫ g.eval _) ≫ _ = _ ≫ F.map ((f.eval c ×ₘ f.eval d) ≫ (g.eval c ×ₘ g.eval d))
    rw [Category.assoc, hg, ← Category.assoc, hf, Category.assoc, F.map_comp]
  | whiskerLeft Z f hf => exact square_whiskerLeft F _ _ _ _ _ hf
  | whiskerRight f Z hf => exact square_whiskerRight F _ _ _ _ _ hf
  | assoc X Y Z => exact square_assoc F (objBox F S T X).hom (objBox F S T Y).hom (objBox F S T Z).hom
  | assocInv X Y Z =>
    exact square_inv F _ _ (square_assoc F (objBox F S T X).hom (objBox F S T Y).hom (objBox F S T Z).hom)
      (Iso.inv_hom_id _) (Iso.hom_inv_id _)
  | leftUnitor X => exact square_leftUnitor F _
  | leftUnitorInv X =>
    exact square_inv F _ _ (square_leftUnitor F (objBox F S T X).hom) (Iso.inv_hom_id _) (Iso.hom_inv_id _)
  | rightUnitor X => exact square_rightUnitor F _
  | rightUnitorInv X =>
    exact square_inv F _ _ (square_rightUnitor F (objBox F S T X).hom) (Iso.inv_hom_id _) (Iso.hom_inv_id _)
  | braid X Y => exact hF.square_braid _ _
  | braidInv X Y =>
    exact square_inv F _ _ (hF.square_braid (objBox F S T X).hom (objBox F S T Y).hom) (Iso.inv_hom_id _)
      (Prod.ext (Iso.hom_inv_id _) (Iso.hom_inv_id _))
  | twist X => exact hF.square_twist _
  | twistInv X =>
    exact square_inv F _ _ (hF.square_twist (objBox F S T X).hom) (IsIso.inv_hom_id _)
      (Prod.ext (IsIso.hom_inv_id _) (IsIso.hom_inv_id _))
  | cup i => exact square_cup F (P := (S.V i, T.V i)) (Q := (S.V' i, T.V' i)) (c.cup i ×ₘ d.cup i)
  | cap i => exact square_cap F (P := (S.V' i, T.V' i)) (Q := (S.V i, T.V i)) (c.cap i ×ₘ d.cap i)
  | coupon j =>
    change (_ ≫ _ ≫ (objBox F S T _).inv) ≫ _ = _
    rw [Category.assoc, Category.assoc, Iso.inv_hom_id, Category.comp_id]
    rfl

/-- **The value of a closed diagram with labels `X ⊠ Y` is the product of its two values.** -/
theorem closed_box (hF : Respects F) (c : Colouring J S) (d : Colouring J T) (f : Diagram J .unit .unit) :
    f.eval (c.box F d) = ε F ≫ F.map (X := 𝟙_ (C × D)) (Y := 𝟙_ (C × D)) (f.eval c ×ₘ f.eval d) ≫ η F :=
  square_closed F _ _ (eval_box hF c d f)

/-- **A relation between diagrams that holds for the labels `X` and for the labels `Y` holds for the labels `X ⊠ Y`.**
For example the two rules that straighten a strand. -/
theorem eval_box_congr (hF : Respects F) (c : Colouring J S) (d : Colouring J T) {X Y : Ends I} {f g : Diagram J X Y}
    (hc : f.eval c = g.eval c) (hd : f.eval d = g.eval d) : f.eval (c.box F d) = g.eval (c.box F d) := by
  rw [← cancel_mono (objBox F S T Y).hom, eval_box hF, eval_box hF, hc, hd]

end Box

end MathlibExt.LabelledDiagram
