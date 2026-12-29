/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.CategoryTheory.Monoidal.Linear
import Mathlib.LinearAlgebra.Finsupp.LinearCombination
import Mathlib.LinearAlgebra.Quotient.Basic
import Mathlib.LinearAlgebra.BilinearMap
import Mathlib.Tactic.CategoryTheory.Monoidal.Basic

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# The horizontal trace of a linear monoidal category

Think of a morphism of a monoidal category `C` as a picture in a rectangle. Pictures in the annulus,
with `X` on the inner circle and `Y` on the outer one, come from pictures `X ⊗ W ⟶ W ⊗ Y`: the
strands `W` leave the rectangle on one side and enter it on the other, and gluing the two sides gives
the annulus. Sliding `φ : V ⟶ W` across the glued line gives the relation `slide`:
`[f ≫ φ ▷ Y] = [X ◁ φ ≫ f]` for `f : X ⊗ W ⟶ V ⊗ Y`.

`HTr R C` is the category with these classes as morphisms, over any commutative ring `R`.
Composition puts one annulus around the other.
-/

namespace MathlibExt

open CategoryTheory MonoidalCategory

universe v u r

/-- Objects of the horizontal trace: those of `C`, placed on a circle. The ring `R` is a parameter
because the morphisms are `R`-linear combinations. -/
structure HTr (_R : Type r) (C : Type u) where
  /-- the underlying object -/
  obj : C

variable (R : Type r) [CommRing R] (C : Type u) [Category.{v} C] [Preadditive C] [Linear R C]
  [MonoidalCategory C] [MonoidalPreadditive C] [MonoidalLinear R C]

namespace HTr

variable {C}

/-- a picture in the cut annulus: some strands `W` cross the cut -/
abbrev Pic (X Y : C) := Σ W : C, (X ⊗ W ⟶ W ⊗ Y)

/-- the linear relations and the sliding relation -/
inductive Rel (X Y : C) : (Pic X Y →₀ R) → Prop
  | add (W : C) (f g : X ⊗ W ⟶ W ⊗ Y) :
      Rel X Y (.single ⟨W, f + g⟩ 1 - .single ⟨W, f⟩ 1 - .single ⟨W, g⟩ 1)
  | smul (W : C) (r : R) (f : X ⊗ W ⟶ W ⊗ Y) :
      Rel X Y (.single ⟨W, r • f⟩ 1 - r • .single ⟨W, f⟩ 1)
  | slide {V W : C} (φ : V ⟶ W) (f : X ⊗ W ⟶ V ⊗ Y) :
      Rel X Y (.single ⟨W, f ≫ φ ▷ Y⟩ 1 - .single ⟨V, X ◁ φ ≫ f⟩ 1)

/-- the skein of pictures in the annulus from `X` to `Y` -/
def Skein (X Y : C) := (Pic X Y →₀ R) ⧸ Submodule.span R {x | Rel R X Y x}

noncomputable instance (X Y : C) : AddCommGroup (Skein R X Y) :=
  inferInstanceAs (AddCommGroup (_ ⧸ _))

noncomputable instance (X Y : C) : Module R (Skein R X Y) :=
  inferInstanceAs (Module R (_ ⧸ _))

variable {R}

section
variable (R)
/-- the class of a picture -/
noncomputable def cls {X Y : C} (W : C) (f : X ⊗ W ⟶ W ⊗ Y) : Skein R X Y :=
  Submodule.Quotient.mk (.single ⟨W, f⟩ 1)
end

variable {X Y Z : C}

theorem cls_add (W : C) (f g : X ⊗ W ⟶ W ⊗ Y) : cls R W (f + g) = cls R W f + cls R W g := by
  have := (Submodule.Quotient.mk_eq_zero (Submodule.span R {x | Rel R X Y x})).2 (Submodule.subset_span (Rel.add (R := R) W f g))
  rw [Submodule.Quotient.mk_sub, Submodule.Quotient.mk_sub, sub_sub, sub_eq_zero] at this
  exact this

theorem cls_smul (W : C) (r : R) (f : X ⊗ W ⟶ W ⊗ Y) : cls R W (r • f) = r • cls R W f := by
  have := (Submodule.Quotient.mk_eq_zero (Submodule.span R {x | Rel R X Y x})).2 (Submodule.subset_span (Rel.smul (R := R) W r f))
  rw [Submodule.Quotient.mk_sub, Submodule.Quotient.mk_smul, sub_eq_zero] at this
  exact this

/-- **Sliding across the cut.** -/
theorem slide {V W : C} (φ : V ⟶ W) (f : X ⊗ W ⟶ V ⊗ Y) :
    cls R W (f ≫ φ ▷ Y) = cls R V (X ◁ φ ≫ f) := by
  have := (Submodule.Quotient.mk_eq_zero (Submodule.span R {x | Rel R X Y x})).2 (Submodule.subset_span (Rel.slide (R := R) φ f))
  rw [Submodule.Quotient.mk_sub, sub_eq_zero] at this
  exact this

/-- linear maps out of the skein -/
noncomputable def desc {M : Type*} [AddCommGroup M] [Module R M]
    (F : ∀ W : C, (X ⊗ W ⟶ W ⊗ Y) →ₗ[R] M)
    (h : ∀ {V W : C} (φ : V ⟶ W) (f : X ⊗ W ⟶ V ⊗ Y), F W (f ≫ φ ▷ Y) = F V (X ◁ φ ≫ f)) :
    Skein R X Y →ₗ[R] M :=
  Submodule.liftQ _ (Finsupp.linearCombination R fun p : Pic X Y => F p.1 p.2) (by
    rw [Submodule.span_le]
    rintro _ (⟨W, f, g⟩ | ⟨W, r, f⟩ | ⟨φ, f⟩) <;>
      simp [LinearMap.mem_ker, h])

@[simp] theorem desc_cls {M : Type*} [AddCommGroup M] [Module R M]
    (F : ∀ W : C, (X ⊗ W ⟶ W ⊗ Y) →ₗ[R] M) (h) (W : C) (f : X ⊗ W ⟶ W ⊗ Y) :
    desc F h (cls R W f) = F W f :=
  (Submodule.liftQ_apply _ _ _).trans (by simp)

theorem Skein.induction {P : Skein R X Y → Prop} (h : ∀ W f, P (cls R W f))
    (hadd : ∀ x y, P x → P y → P (x + y)) (x : Skein R X Y) : P x := by
  obtain ⟨x, rfl⟩ := Submodule.Quotient.mk_surjective _ x
  induction x using Finsupp.induction_linear with
  | zero =>
    have := h (𝟙_ C) 0
    rwa [show cls R (𝟙_ C) (0 : X ⊗ 𝟙_ C ⟶ 𝟙_ C ⊗ Y) = 0 by
      simpa using cls_smul (R := R) (𝟙_ C) 0 (0 : X ⊗ 𝟙_ C ⟶ 𝟙_ C ⊗ Y)] at this
  | add x y hx hy => rw [Submodule.Quotient.mk_add]; exact hadd _ _ hx hy
  | single p r =>
    have := h p.1 (r • p.2)
    rw [cls_smul] at this
    convert this using 1
    rw [cls, ← Submodule.Quotient.mk_smul, Finsupp.smul_single, smul_eq_mul, mul_one]

theorem Skein.hom_ext {M : Type*} [AddCommGroup M] [Module R M] {F G : Skein R X Y →ₗ[R] M}
    (h : ∀ W f, F (cls R W f) = G (cls R W f)) : F = G :=
  LinearMap.ext fun x => Skein.induction (P := fun x => F x = G x) h
    (fun x y hx hy => by change F (x + y) = G (x + y); rw [map_add, map_add]; exact congrArg₂ (· + ·) hx hy) x

/-- put `g` around `f` -/
def stack {W V : C} (f : X ⊗ W ⟶ W ⊗ Y) (g : Y ⊗ V ⟶ V ⊗ Z) : X ⊗ (W ⊗ V) ⟶ (W ⊗ V) ⊗ Z :=
  (α_ X W V).inv ≫ f ▷ V ≫ (α_ W Y V).hom ≫ W ◁ g ≫ (α_ W V Z).inv

/-- composition in the annulus -/
noncomputable def comp : Skein R X Y →ₗ[R] Skein R Y Z →ₗ[R] Skein R X Z :=
  desc (fun W =>
    { toFun := fun f => desc (fun V =>
        { toFun := fun g => cls R (W ⊗ V) (stack f g)
          map_add' := fun g g' => by rw [← cls_add]; congr 1; simp [stack]
          map_smul' := fun r g => by
            rw [RingHom.id_apply, ← cls_smul]; congr 1; simp [stack] })
        (fun {V V'} φ g => by
          have := slide (R := R) (W ◁ φ) ((α_ X W V').inv ≫ f ▷ V' ≫ (α_ W Y V').hom ≫ W ◁ g ≫
            (α_ W V Z).inv)
          refine Eq.trans (congrArg (cls R (W ⊗ V')) ?_) (this.trans (congrArg (cls R (W ⊗ V)) ?_))
          · simp [stack]
          · symm
            simp only [stack, MonoidalCategory.whiskerLeft_comp, Category.assoc]
            rw [associator_inv_naturality_right_assoc, whisker_exchange_assoc]
            simp)
      map_add' := fun f f' => Skein.hom_ext fun V g => by
        simp only [desc_cls, LinearMap.add_apply, LinearMap.coe_mk, AddHom.coe_mk]
        rw [← cls_add]; congr 1; simp [stack]
      map_smul' := fun r f => Skein.hom_ext fun V g => by
        simp only [desc_cls, LinearMap.smul_apply, LinearMap.coe_mk, AddHom.coe_mk,
          RingHom.id_apply]
        rw [← cls_smul]; congr 1; simp [stack] })
    (fun {W W'} φ f => Skein.hom_ext fun V g => by
      simp only [LinearMap.coe_mk, AddHom.coe_mk, desc_cls]
      have := slide (R := R) (φ ▷ V) ((α_ X W' V).inv ≫ f ▷ V ≫ (α_ W Y V).hom ≫ W ◁ g ≫
            (α_ W V Z).inv)
      refine Eq.trans (congrArg (cls R (W' ⊗ V)) ?_) (this.trans (congrArg (cls R (W ⊗ V)) ?_))
      · simp only [stack, comp_whiskerRight, Category.assoc]
        rw [associator_naturality_left_assoc, ← whisker_exchange_assoc]
        simp
      · simp [stack])

@[simp] theorem comp_cls {W V : C} (f : X ⊗ W ⟶ W ⊗ Y) (g : Y ⊗ V ⟶ V ⊗ Z) :
    comp (cls R W f) (cls R V g) = cls R (W ⊗ V) (stack f g) := by
  simp [comp]

section
variable (R)
/-- a picture that does not cross the cut -/
noncomputable def ofHom (f : X ⟶ Y) : Skein R X Y := cls R (𝟙_ C) ((ρ_ X).hom ≫ f ≫ (λ_ Y).inv)
end

/-- an isomorphism of the strands at the cut does not change the class -/
theorem cls_iso {V W : C} (e : V ≅ W) (f : X ⊗ V ⟶ V ⊗ Y) :
    cls R W (X ◁ e.inv ≫ f ≫ e.hom ▷ Y) = cls R V f := by
  have := slide (R := R) e.hom (X ◁ e.inv ≫ f)
  rw [Category.assoc] at this
  rw [this, ← MonoidalCategory.whiskerLeft_comp_assoc]
  simp

theorem ofHom_comp (f : X ⟶ Y) {V : C} (g : Y ⊗ V ⟶ V ⊗ Z) :
    comp (ofHom R f) (cls R V g) = cls R V (f ▷ V ≫ g) := by
  rw [ofHom, comp_cls, ← cls_iso (λ_ V).symm (f ▷ V ≫ g)]
  congr 1
  simp only [stack, Iso.symm_hom, Iso.symm_inv]
  monoidal

theorem comp_ofHom {W : C} (f : X ⊗ W ⟶ W ⊗ Y) (g : Y ⟶ Z) :
    comp (cls R W f) (ofHom R g) = cls R W (f ≫ W ◁ g) := by
  rw [ofHom, comp_cls, ← cls_iso (ρ_ W).symm (f ≫ W ◁ g)]
  congr 1
  simp only [stack, Iso.symm_hom, Iso.symm_inv]
  monoidal

theorem comp_assoc {T : C} (x : Skein R X Y) (y : Skein R Y Z) (z : Skein R Z T) :
    comp (comp x y) z = comp x (comp y z) := by
  induction x using Skein.induction with
  | hadd x x' h h' => simp [h, h']
  | h W f =>
  induction y using Skein.induction with
  | hadd x x' h h' => simp [h, h']
  | h V g =>
  induction z using Skein.induction with
  | hadd x x' h h' => simp only [map_add, h, h']
  | h U k =>
  rw [comp_cls, comp_cls, comp_cls, comp_cls, ← cls_iso (α_ W V U) (stack (stack f g) k)]
  congr 1
  simp only [stack]
  monoidal

noncomputable instance : Category (HTr R C) where
  Hom X Y := Skein R X.obj Y.obj
  id X := ofHom R (𝟙 X.obj)
  comp x y := comp x y
  id_comp x := by
    induction x using Skein.induction with
    | hadd x x' h h' => simp [h, h']
    | h W f => rw [ofHom_comp]; simp
  comp_id x := by
    induction x using Skein.induction with
    | hadd x x' h h' => simp [h, h']
    | h W f => rw [comp_ofHom]; simp
  assoc := comp_assoc

noncomputable instance : Preadditive (HTr R C) where
  homGroup X Y := inferInstanceAs (AddCommGroup (Skein R X.obj Y.obj))
  add_comp X Y Z f f' g :=
    LinearMap.map_add₂ (comp (R := R) (X := X.obj) (Y := Y.obj) (Z := Z.obj)) f f' g
  comp_add X Y Z f g g' :=
    LinearMap.map_add ((comp (R := R) (X := X.obj) (Y := Y.obj) (Z := Z.obj)) f) g g'

noncomputable instance : Linear R (HTr R C) where
  homModule X Y := inferInstanceAs (Module R (Skein R X.obj Y.obj))
  smul_comp X Y Z r f g :=
    LinearMap.map_smul₂ (comp (R := R) (X := X.obj) (Y := Y.obj) (Z := Z.obj)) r f g
  comp_smul X Y Z f r g :=
    LinearMap.map_smul ((comp (R := R) (X := X.obj) (Y := Y.obj) (Z := Z.obj)) f) r g

end HTr

end MathlibExt
