import MathlibExt.ModifiedTrace.RibbonGraph
import MathlibExt.ModifiedTrace.Circle

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Cutting a ribbon graph at a coloured edge

`ModifiedTrace C K` is a trace on a class of objects of `C` that is cyclic and compatible with partial
traces. Cut a diagram at a level that meets an edge coloured in the class. This writes its value as
`a ≫ b` through an object `W` of the class (`Cut`), and gives a functional `g ↦ tr (b ≫ g ≫ a)`.

`Cut.val_eq`: all cuts of one diagram give the same functional.
-/

set_option autoImplicit false

namespace MathlibExt

open CategoryTheory MonoidalCategory BraidedCategory BalancedCategory

namespace RibbonTrace

universe v u w

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]
  [RightRigidCategory C] [RibbonCategory C]

/-- The partial trace of a morphism `X ⊗ Y ⟶ X' ⊗ Y`, a morphism `X ⟶ X'`. -/
noncomputable def ptrH {X X' Y : C} (f : X ⊗ Y ⟶ X' ⊗ Y) : X ⟶ X' :=
  𝟙 X ⊗≫ X ◁ η_ Y Yᘁ ⊗≫ (f ≫ X' ◁ twist Y) ▷ Yᘁ ⊗≫ X' ◁ rcap Y ⊗≫ 𝟙 X'

/-- Morphisms of the open strand leave the partial trace of `g : X ⊗ Y ⟶ X' ⊗ Y`. -/
theorem ptrR_sandwich {X X' W Y : C} (b : W ⟶ X) (g : X ⊗ Y ⟶ X' ⊗ Y) (a : X' ⟶ W) :
    ptrR (b ▷ Y ≫ g ≫ a ▷ Y) = b ≫ ptrH g ≫ a := by
  calc _ = 𝟙 W ⊗≫ (W ◁ η_ Y Yᘁ ≫ b ▷ (Y ⊗ Yᘁ)) ⊗≫ (g ≫ (a ▷ Y ≫ W ◁ twist Y)) ▷ Yᘁ ⊗≫
          W ◁ rcap Y ⊗≫ 𝟙 W := by rw [ptrR]; monoidal
    _ = 𝟙 W ⊗≫ (b ▷ 𝟙_ C ≫ X ◁ η_ Y Yᘁ) ⊗≫ (g ≫ X' ◁ twist Y) ▷ Yᘁ ⊗≫
          (a ▷ (Y ⊗ Yᘁ) ≫ W ◁ rcap Y) ⊗≫ 𝟙 W := by
        rw [whisker_exchange b, ← whisker_exchange a (twist Y)]; monoidal
    _ = _ := by rw [← whisker_exchange a, ptrH]; monoidal

variable (C) in
/-- **A modified trace** with values in `K`: a class of objects, closed under retracts and under
tensoring, with a trace on endomorphisms of its members that is cyclic and compatible with partial
traces. -/
structure ModifiedTrace (K : Type w) where
  /-- The class of objects on which the trace is defined. -/
  mem : C → Prop
  mem_retract {X W : C} : mem X → ∀ (a : W ⟶ X) (b : X ⟶ W), a ≫ b = 𝟙 W → mem W
  mem_tensorRight {X : C} : mem X → ∀ W : C, mem (X ⊗ W)
  /-- The trace. -/
  tr {X : C} : mem X → (X ⟶ X) → K
  tr_comm {X Y : C} (hX : mem X) (hY : mem Y) (u : X ⟶ Y) (v : Y ⟶ X) :
    tr hX (u ≫ v) = tr hY (v ≫ u)
  tr_ptrR {X W : C} (hX : mem X) (f : X ⊗ W ⟶ X ⊗ W) :
    tr (mem_tensorRight hX W) f = tr hX (ptrR f)

namespace ModifiedTrace

variable {K : Type w} (M : ModifiedTrace C K)

theorem mem_tensorLeft {X : C} (h : M.mem X) (W : C) : M.mem (W ⊗ X) :=
  M.mem_retract (M.mem_tensorRight h W) (β_ W X).hom (β_ W X).inv (Iso.hom_inv_id _)

theorem mem_dual {X : C} (h : M.mem X) : M.mem Xᘁ := by
  refine M.mem_retract (M.mem_tensorLeft (M.mem_tensorRight h Xᘁ) Xᘁ)
    ((ρ_ _).inv ≫ Xᘁ ◁ η_ X Xᘁ) ((α_ _ _ _).inv ≫ ε_ X Xᘁ ▷ Xᘁ ≫ (λ_ _).hom) ?_
  have := ExactPairing.coevaluation_evaluation X Xᘁ
  rw [Category.assoc, reassoc_of% this]; simp

/-- The value of a diagram cut at an object `W` of the class, as a functional of what is
plugged in: `g ↦ tr (b ≫ g ≫ a)`. -/
def val {X Y W : C} (h : M.mem W) (a : X ⟶ W) (b : W ⟶ Y) (g : Y ⟶ X) : K := M.tr h (b ≫ g ≫ a)

theorem val_source {X Y W : C} (h : M.mem W) (hX : M.mem X) (a : X ⟶ W) (b : W ⟶ Y) (g : Y ⟶ X) :
    M.val h a b g = M.tr hX ((a ≫ b) ≫ g) := by
  rw [val, ← Category.assoc, M.tr_comm h hX, Category.assoc]

theorem val_target {X Y W : C} (h : M.mem W) (hY : M.mem Y) (a : X ⟶ W) (b : W ⟶ Y) (g : Y ⟶ X) :
    M.val h a b g = M.tr hY (g ≫ a ≫ b) := by
  rw [val, M.tr_comm h hY, Category.assoc]

theorem val_slide {X Y W W' : C} (h : M.mem W) (h' : M.mem W') (u : W ⟶ W') (a : X ⟶ W)
    (b : W' ⟶ Y) (g : Y ⟶ X) : M.val h a (u ≫ b) g = M.val h' (a ≫ u) b g := by
  rw [val, val, Category.assoc, M.tr_comm h h']; simp only [Category.assoc]

theorem val_whiskerRight {X Y W : C} (h : M.mem W) (a : X ⟶ W) (b : W ⟶ Y) (Z : C)
    (g : Y ⊗ Z ⟶ X ⊗ Z) (h' : M.mem (W ⊗ Z)) :
    M.val h' (a ▷ Z) (b ▷ Z) g = M.val h a b (ptrH g) := by
  rw [val, val, ← ptrR_sandwich, ← M.tr_ptrR]

theorem val_whiskerLeft {X Y W : C} (h : M.mem W) (a : X ⟶ W) (b : W ⟶ Y) (Z : C)
    (g : Z ⊗ Y ⟶ Z ⊗ X) (h' : M.mem (Z ⊗ W)) :
    M.val h' (Z ◁ a) (Z ◁ b) g = M.val h a b (ptrH ((β_ Y Z).hom ≫ g ≫ (β_ X Z).inv)) := by
  have key := M.tr_comm h' (M.mem_tensorRight h Z) (Z ◁ b ≫ g ≫ (β_ X Z).inv ≫ a ▷ Z)
    (β_ W Z).hom
  rw [← M.val_whiskerRight h a b Z _ (M.mem_tensorRight h Z), val, val]
  simpa only [Category.assoc, braiding_naturality_left, Iso.inv_hom_id_assoc,
    ← braiding_naturality_left_assoc] using key

end ModifiedTrace

end RibbonTrace

namespace RibbonGraph

open RibbonTrace

universe v u w

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]
  [RightRigidCategory C] [RibbonCategory C] {K : Type w} (M : ModifiedTrace C K)

/-- A word has a letter whose colour satisfies `P`. -/
def Coloured (P : C → Prop) : RibObj C → Prop
  | .of V => P V
  | .unit => False
  | .tensor X Y => Coloured P X ∨ Coloured P Y
  | .dual X => Coloured P X

variable {M} in
theorem Coloured.mem : ∀ {X : RibObj C}, Coloured M.mem X → M.mem (obj X)
  | .of _, h => h
  | .tensor _ _, .inl h => M.mem_tensorRight h.mem _
  | .tensor _ _, .inr h => M.mem_tensorLeft h.mem _
  | .dual _, h => M.mem_dual (Coloured.mem (X := _) h)

/-- The bottom or the top of a diagram has an end whose colour satisfies `P`. -/
def Diagram.HasEnd (P : C → Prop) {X Y : RibObj C} (_ : Diagram X Y) : Prop :=
  Coloured P X ∨ Coloured P Y

/-- The diagram has an edge whose colour satisfies `P`. -/
def Diagram.HasEdge (P : C → Prop) : ∀ {X Y : RibObj C}, Diagram X Y → Prop
  | _, _, .comp f g => f.HasEdge P ∨ g.HasEdge P
  | _, _, .whiskerLeft Z f => Coloured P Z ∨ f.HasEdge P
  | _, _, .whiskerRight f Z => f.HasEdge P ∨ Coloured P Z
  | _, _, .id X => (Diagram.id X).HasEnd P
  | _, _, .assoc X Y Z => (Diagram.assoc X Y Z).HasEnd P
  | _, _, .assocInv X Y Z => (Diagram.assocInv X Y Z).HasEnd P
  | _, _, .leftUnitor X => (Diagram.leftUnitor X).HasEnd P
  | _, _, .leftUnitorInv X => (Diagram.leftUnitorInv X).HasEnd P
  | _, _, .rightUnitor X => (Diagram.rightUnitor X).HasEnd P
  | _, _, .rightUnitorInv X => (Diagram.rightUnitorInv X).HasEnd P
  | _, _, .braid X Y => (Diagram.braid X Y).HasEnd P
  | _, _, .braidInv X Y => (Diagram.braidInv X Y).HasEnd P
  | _, _, .cup X => (Diagram.cup X).HasEnd P
  | _, _, .cap X => (Diagram.cap X).HasEnd P
  | _, _, .twist X => (Diagram.twist X).HasEnd P
  | _, _, .twistInv X => (Diagram.twistInv X).HasEnd P
  | _, _, .coupon f => (Diagram.coupon f).HasEnd P

/-- **The cuts of a diagram** at a level that meets an edge with colour in the class: `Cut T W a b` says
that the part of `T` before the level has value `a`, the part after it has value `b`, and `W` is the
object at the level. -/
inductive Cut : ∀ {X Y : RibObj C}, Diagram X Y → ∀ W : C, (obj X ⟶ W) → (W ⟶ obj Y) → Prop
  | source {X Y : RibObj C} (T : Diagram X Y) (h : Coloured M.mem X) : Cut T (obj X) (𝟙 _) T.eval
  | target {X Y : RibObj C} (T : Diagram X Y) (h : Coloured M.mem Y) : Cut T (obj Y) T.eval (𝟙 _)
  | first {X Y Z : RibObj C} {S : Diagram X Y} (T : Diagram Y Z) {W : C} {a : obj X ⟶ W}
      {b : W ⟶ obj Y} : Cut S W a b → Cut (S.comp T) W a (b ≫ T.eval)
  | second {X Y Z : RibObj C} (S : Diagram X Y) {T : Diagram Y Z} {W : C} {a : obj Y ⟶ W}
      {b : W ⟶ obj Z} : Cut T W a b → Cut (S.comp T) W (S.eval ≫ a) b
  | left (Z : RibObj C) {X Y : RibObj C} {T : Diagram X Y} {W : C} {a : obj X ⟶ W}
      {b : W ⟶ obj Y} : Cut T W a b → Cut (T.whiskerLeft Z) (obj Z ⊗ W) (obj Z ◁ a) (obj Z ◁ b)
  | right {X Y : RibObj C} {T : Diagram X Y} (Z : RibObj C) {W : C} {a : obj X ⟶ W}
      {b : W ⟶ obj Y} : Cut T W a b → Cut (T.whiskerRight Z) (W ⊗ obj Z) (a ▷ obj Z) (b ▷ obj Z)

variable {M}

theorem Cut.mem {X Y : RibObj C} {T : Diagram X Y} {W : C} {a : obj X ⟶ W} {b : W ⟶ obj Y}
    (h : Cut M T W a b) : M.mem W := by
  induction h with
  | source _ h => exact h.mem
  | target _ h => exact h.mem
  | first _ _ ih => exact ih
  | second _ _ ih => exact ih
  | left _ _ ih => exact M.mem_tensorLeft ih _
  | right _ _ ih => exact M.mem_tensorRight ih _

theorem Cut.eval {X Y : RibObj C} {T : Diagram X Y} {W : C} {a : obj X ⟶ W} {b : W ⟶ obj Y}
    (h : Cut M T W a b) : a ≫ b = T.eval := by
  induction h with
  | source _ h => exact Category.id_comp _
  | target _ h => exact Category.comp_id _
  | first _ _ ih => rw [← Category.assoc, ih]; rfl
  | second _ _ ih => rw [Category.assoc, ih]; rfl
  | left _ _ ih => rw [← MonoidalCategory.whiskerLeft_comp, ih]; rfl
  | right _ _ ih => rw [← comp_whiskerRight, ih]; rfl

/-- If an end of the diagram is coloured in the class, the value of a cut depends only on `F`. -/
theorem Cut.val_eq_of_boundary {X Y : RibObj C} {T T' : Diagram X Y} (hT : T.eval = T'.eval)
    (hc : Coloured M.mem X ∨ Coloured M.mem Y) {W W' : C} {a : obj X ⟶ W} {b : W ⟶ obj Y}
    {a' : obj X ⟶ W'} {b' : W' ⟶ obj Y} (h : Cut M T W a b) (h' : Cut M T' W' a' b')
    (g : obj Y ⟶ obj X) : M.val h.mem a b g = M.val h'.mem a' b' g := by
  rcases hc with hc | hc
  · rw [M.val_source _ hc.mem, M.val_source _ hc.mem, h.eval, h'.eval, hT]
  · rw [M.val_target _ hc.mem, M.val_target _ hc.mem, h.eval, h'.eval, hT]

/-- A diagram with an edge in the class can be cut there. -/
theorem exists_cut : ∀ {X Y : RibObj C} {T : Diagram X Y}, T.HasEdge M.mem →
    ∃ W a b, Cut M T W a b := by
  intro X Y T
  induction T with
  | comp f g hf hg =>
    rintro (h | h)
    · obtain ⟨W, a, b, h⟩ := hf h; exact ⟨_, _, _, h.first g⟩
    · obtain ⟨W, a, b, h⟩ := hg h; exact ⟨_, _, _, h.second f⟩
  | whiskerLeft Z f hf =>
    rintro (h | h)
    · exact ⟨_, _, _, .source _ (.inl h)⟩
    · obtain ⟨W, a, b, h⟩ := hf h; exact ⟨_, _, _, h.left Z⟩
  | whiskerRight f Z hf =>
    rintro (h | h)
    · obtain ⟨W, a, b, h⟩ := hf h; exact ⟨_, _, _, h.right Z⟩
    · exact ⟨_, _, _, .source _ (.inr h)⟩
  | _ =>
    rintro (h | h)
    · exact ⟨_, _, _, .source _ h⟩
    · exact ⟨_, _, _, .target _ h⟩

/-- **All cuts of a diagram have the same value.** -/
theorem Cut.val_eq {X Y : RibObj C} {T : Diagram X Y} {W W' : C} {a : obj X ⟶ W} {b : W ⟶ obj Y}
    {a' : obj X ⟶ W'} {b' : W' ⟶ obj Y} (h : Cut M T W a b) (h' : Cut M T W' a' b')
    (g : obj Y ⟶ obj X) : M.val h.mem a b g = M.val h'.mem a' b' g := by
  induction T generalizing W W' with
  | comp S T hS hT =>
    cases h with
    | source _ hc => exact Cut.val_eq_of_boundary rfl (.inl hc) (.source _ hc) h' g
    | target _ hc => exact Cut.val_eq_of_boundary rfl (.inr hc) (.target _ hc) h' g
    | first _ h =>
      cases h' with
      | source _ hc => exact Cut.val_eq_of_boundary rfl (.inl hc) (h.first _) (.source _ hc) g
      | target _ hc => exact Cut.val_eq_of_boundary rfl (.inr hc) (h.first _) (.target _ hc) g
      | first _ h' => simpa [ModifiedTrace.val] using hS h h' (T.eval ≫ g)
      | second _ h' =>
        rename_i b₁ a₁
        have key := M.val_slide h.mem h'.mem (b₁ ≫ a₁) a b' g
        simpa only [← h'.eval, ← h.eval, Category.assoc] using key
    | second _ h =>
      cases h' with
      | source _ hc => exact Cut.val_eq_of_boundary rfl (.inl hc) (h.second _) (.source _ hc) g
      | target _ hc => exact Cut.val_eq_of_boundary rfl (.inr hc) (h.second _) (.target _ hc) g
      | first _ h' =>
        rename_i a₁ b₁
        have key := (M.val_slide h'.mem h.mem (b₁ ≫ a₁) a' b g).symm
        simpa only [← h'.eval, ← h.eval, Category.assoc] using key
      | second _ h' => simpa [ModifiedTrace.val] using hT h h' (g ≫ S.eval)
  | whiskerLeft Z T hT =>
    cases h with
    | source _ hc => exact Cut.val_eq_of_boundary rfl (.inl hc) (.source _ hc) h' g
    | target _ hc => exact Cut.val_eq_of_boundary rfl (.inr hc) (.target _ hc) h' g
    | left _ h =>
      cases h' with
      | source _ hc => exact Cut.val_eq_of_boundary rfl (.inl hc) (h.left _) (.source _ hc) g
      | target _ hc => exact Cut.val_eq_of_boundary rfl (.inr hc) (h.left _) (.target _ hc) g
      | left _ h' => rw [M.val_whiskerLeft h.mem, M.val_whiskerLeft h'.mem, hT h h']
  | whiskerRight T Z hT =>
    cases h with
    | source _ hc => exact Cut.val_eq_of_boundary rfl (.inl hc) (.source _ hc) h' g
    | target _ hc => exact Cut.val_eq_of_boundary rfl (.inr hc) (.target _ hc) h' g
    | right _ h =>
      cases h' with
      | source _ hc => exact Cut.val_eq_of_boundary rfl (.inl hc) (h.right _) (.source _ hc) g
      | target _ hc => exact Cut.val_eq_of_boundary rfl (.inr hc) (h.right _) (.target _ hc) g
      | right _ h' => rw [M.val_whiskerRight h.mem, M.val_whiskerRight h'.mem, hT h h']
  | _ =>
    cases h with
    | source _ hc => exact Cut.val_eq_of_boundary rfl (.inl hc) (.source _ hc) h' g
    | target _ hc => exact Cut.val_eq_of_boundary rfl (.inr hc) (.target _ hc) h' g

end RibbonGraph
end MathlibExt
