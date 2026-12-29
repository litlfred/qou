import MathlibExt.CategoryTheory.Linear.Regular
import Mathlib.CategoryTheory.Monoidal.Mod
import Mathlib.CategoryTheory.Monoidal.Linear
import Mathlib.CategoryTheory.Monoidal.Rigid.Basic
import Mathlib.Tactic.CategoryTheory.Coherence

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Modules over a separable algebra in a monoidal category

`A` is an algebra (`MonObj`) in a monoidal category `C`. It is `Separable` when its multiplication
has a section that is a morphism of bimodules.

* `Separable.regular`: Maschke's theorem. If every morphism of `C` has a generalised inverse, then
  so has every morphism of `A`-modules: average the inverse in `C` over the section.
* `free`, `right`: the free module functor and the functor `M ↦ M ⊗ L`.
* `rightAdj`: for a self-dual object `L` the functor `M ↦ M ⊗ L` is its own adjoint.
* `finrank_free`: morphisms out of a free module are morphisms out of its generator.

-- Ref: [kirillov-ostrik2002] Section 1.
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory Module MonObj

namespace CategoryTheory.SeparableAlgebra

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] {A : C} [MonObj A]

/-! ## Modules, with the action written as a morphism `A ⊗ M ⟶ M` -/

/-- The action map of a module. -/
def act (M : Mod C A) : A ⊗ M.X ⟶ M.X := ModObj.smul (M := A) (X := M.X)

@[reassoc]
theorem one_act (M : Mod C A) : η[A] ▷ M.X ≫ act M = (λ_ M.X).hom :=
  ModObj.one_smul (M := A) M.X

@[reassoc]
theorem mul_act (M : Mod C A) :
    μ[A] ▷ M.X ≫ act M = (α_ A A M.X).hom ≫ A ◁ act M ≫ act M :=
  ModObj.mul_smul (M := A) M.X

@[reassoc]
theorem act_hom {M N : Mod C A} (f : M ⟶ N) : act M ≫ f.hom = A ◁ f.hom ≫ act N :=
  IsMod_Hom.smul_hom (A := A) (f := f.hom)

/-- A module from its action map. -/
def ofAct (X : C) (a : A ⊗ X ⟶ X) (h1 : η[A] ▷ X ≫ a = (λ_ X).hom)
    (h2 : μ[A] ▷ X ≫ a = (α_ A A X).hom ≫ A ◁ a ≫ a) : Mod C A :=
  letI : ModObj A X := ⟨a, h1, h2⟩
  ⟨X⟩

/-- A module morphism from a morphism that commutes with the actions. -/
def homMk {M N : Mod C A} (f : M.X ⟶ N.X) (h : act M ≫ f = A ◁ f ≫ act N) : M ⟶ N :=
  Mod.Hom.mk' f h

@[simp] theorem homMk_hom {M N : Mod C A} (f : M.X ⟶ N.X) (h : act M ≫ f = A ◁ f ≫ act N) :
    (homMk f h).hom = f := rfl

/-! ## Averaging over a separability section -/

variable (A) in
/-- An algebra is *separable* when its multiplication has a section that is a morphism of
bimodules. -/
def Separable : Prop := ∃ σ : A ⟶ A ⊗ A, σ ≫ μ[A] = 𝟙 A ∧
  A ◁ σ ≫ (α_ A A A).inv ≫ μ[A] ▷ A = μ[A] ≫ σ ∧
  σ ▷ A ≫ (α_ A A A).hom ≫ A ◁ μ[A] = μ[A] ≫ σ

/-- The average of a morphism between modules: `h` becomes `m ↦ ∑ e₁ h(e₂ m)`, where
`∑ e₁ ⊗ e₂` is the image of the unit. -/
def avg (σ : A ⟶ A ⊗ A) {M N : Mod C A} (h : M.X ⟶ N.X) : M.X ⟶ N.X :=
  (λ_ M.X).inv ≫ (η[A] ≫ σ) ▷ M.X ≫ (α_ A A M.X).hom ≫ A ◁ (act M ≫ h) ≫ act N

variable {σ : A ⟶ A ⊗ A}

/-- The average written with the action: `a m ↦ ∑ σ(a)₁ h(σ(a)₂ m)`. -/
theorem act_avg (h3 : σ ▷ A ≫ (α_ A A A).hom ≫ A ◁ μ[A] = μ[A] ≫ σ) {M N : Mod C A}
    (h : M.X ⟶ N.X) :
    act M ≫ avg σ h = σ ▷ M.X ≫ (α_ A A M.X).hom ≫ A ◁ (act M ≫ h) ≫ act N := by
  have e1 : (η[A] ≫ σ) ▷ A ≫ (α_ A A A).hom ≫ A ◁ μ[A] = (λ_ A).hom ≫ σ := by
    rw [comp_whiskerRight, Category.assoc, h3, ← Category.assoc, one_mul]
  calc act M ≫ avg σ h
      = (λ_ (A ⊗ M.X)).inv ≫ (η[A] ≫ σ) ▷ (A ⊗ M.X) ≫ (α_ A A (A ⊗ M.X)).hom ≫
          A ◁ (A ◁ act M ≫ act M ≫ h) ≫ act N := by
        unfold avg
        rw [leftUnitor_inv_naturality_assoc, whisker_exchange_assoc,
          associator_naturality_right_assoc]
        simp only [MonoidalCategory.whiskerLeft_comp, Category.assoc]
    _ = (λ_ (A ⊗ M.X)).inv ≫ (η[A] ≫ σ) ▷ (A ⊗ M.X) ≫ (α_ A A (A ⊗ M.X)).hom ≫
          A ◁ ((α_ A A M.X).inv ≫ μ[A] ▷ M.X ≫ act M ≫ h) ≫ act N := by
        rw [mul_act_assoc, Iso.inv_hom_id_assoc]
    _ = ((λ_ A).inv ≫ ((η[A] ≫ σ) ▷ A ≫ (α_ A A A).hom ≫ A ◁ μ[A])) ▷ M.X ≫
          (α_ A A M.X).hom ≫ A ◁ (act M ≫ h) ≫ act N := by monoidal
    _ = _ := by rw [e1, Iso.inv_hom_id_assoc]

/-- The average is a morphism of modules. -/
theorem avg_linear (h2 : A ◁ σ ≫ (α_ A A A).inv ≫ μ[A] ▷ A = μ[A] ≫ σ)
    (h3 : σ ▷ A ≫ (α_ A A A).hom ≫ A ◁ μ[A] = μ[A] ≫ σ) {M N : Mod C A}
    (h : M.X ⟶ N.X) : act M ≫ avg σ h = A ◁ avg σ h ≫ act N := by
  have e1 : A ◁ (η[A] ≫ σ) ≫ (α_ A A A).inv ≫ μ[A] ▷ A = (ρ_ A).hom ≫ σ := by
    rw [MonoidalCategory.whiskerLeft_comp, Category.assoc, h2, ← Category.assoc, mul_one]
  rw [act_avg h3]
  symm
  calc A ◁ avg σ h ≫ act N
      = A ◁ ((λ_ M.X).inv ≫ (η[A] ≫ σ) ▷ M.X ≫ (α_ A A M.X).hom ≫ A ◁ (act M ≫ h)) ≫
          A ◁ act N ≫ act N := by
        unfold avg; simp only [MonoidalCategory.whiskerLeft_comp, Category.assoc]
    _ = A ◁ ((λ_ M.X).inv ≫ (η[A] ≫ σ) ▷ M.X ≫ (α_ A A M.X).hom ≫ A ◁ (act M ≫ h)) ≫
          (α_ A A N.X).inv ≫ μ[A] ▷ N.X ≫ act N := by rw [mul_act, Iso.inv_hom_id_assoc]
    _ = ((ρ_ A).inv ≫ (A ◁ (η[A] ≫ σ) ≫ (α_ A A A).inv ≫ μ[A] ▷ A)) ▷ M.X ≫
          (α_ A A M.X).hom ≫ A ◁ (act M ≫ h) ≫ act N := by
        have e2 : A ◁ (A ◁ (act M ≫ h)) ≫ (α_ A A N.X).inv ≫ μ[A] ▷ N.X =
            (α_ A A (A ⊗ M.X)).inv ≫ μ[A] ▷ (A ⊗ M.X) ≫ A ◁ (act M ≫ h) := by
          rw [← whisker_exchange]; monoidal
        simp only [MonoidalCategory.whiskerLeft_comp, Category.assoc] at e2 ⊢
        rw [reassoc_of% e2]
        monoidal
    _ = _ := by rw [e1, Iso.inv_hom_id_assoc]

theorem avg_id (h1 : σ ≫ μ[A] = 𝟙 A) (M : Mod C A) : avg (M := M) (N := M) σ (𝟙 M.X) = 𝟙 M.X := by
  unfold avg
  rw [Category.comp_id]
  have : (α_ A A M.X).hom ≫ A ◁ act M ≫ act M = μ[A] ▷ M.X ≫ act M := (mul_act M).symm
  rw [this, ← comp_whiskerRight_assoc, Category.assoc, h1, Category.comp_id, one_act,
    Iso.inv_hom_id]

theorem comp_avg {M' M N : Mod C A} (f : M' ⟶ M) (h : M.X ⟶ N.X) :
    f.hom ≫ avg (M := M) (N := N) σ h = avg σ (f.hom ≫ h) := by
  unfold avg
  rw [leftUnitor_inv_naturality_assoc, whisker_exchange_assoc, associator_naturality_right_assoc,
    ← MonoidalCategory.whiskerLeft_comp_assoc, ← act_hom_assoc]

theorem avg_comp {M N N' : Mod C A} (h : M.X ⟶ N.X) (g : N ⟶ N') :
    avg (M := M) (N := N) σ h ≫ g.hom = avg σ (h ≫ g.hom) := by
  unfold avg
  simp only [Category.assoc, act_hom, MonoidalCategory.whiskerLeft_comp]

/-! ## The category of modules over a separable algebra -/

section Preadditive

variable [Preadditive C] [MonoidalPreadditive C]

/-- The underlying morphism. -/
def homFun (M N : Mod C A) : (M ⟶ N) → (M.X ⟶ N.X) := fun f => f.hom

omit [Preadditive C] [MonoidalPreadditive C] in
theorem hom_injective (M N : Mod C A) : Function.Injective (homFun M N) :=
  fun _ _ h => Mod.hom_ext _ _ h

instance (M N : Mod C A) : Zero (M ⟶ N) := ⟨homMk 0 (by simp)⟩
instance (M N : Mod C A) : Add (M ⟶ N) := ⟨fun f g => homMk (f.hom + g.hom) (by simp [act_hom])⟩
instance (M N : Mod C A) : Neg (M ⟶ N) := ⟨fun f => homMk (-f.hom) (by
  have : A ◁ (-f.hom) = -(A ◁ f.hom) := (tensorLeft A).map_neg
  simp [act_hom, this])⟩
instance (M N : Mod C A) : Sub (M ⟶ N) := ⟨fun f g => homMk (f.hom - g.hom) (by
  have : A ◁ (f.hom - g.hom) = A ◁ f.hom - A ◁ g.hom := (tensorLeft A).map_sub
  simp [act_hom, this])⟩
instance (M N : Mod C A) : SMul ℕ (M ⟶ N) := ⟨fun n f => homMk (n • f.hom) (by
  have : A ◁ (n • f.hom) = n • (A ◁ f.hom) := (tensorLeft A).map_nsmul
  simp [act_hom, this])⟩
instance (M N : Mod C A) : SMul ℤ (M ⟶ N) := ⟨fun n f => homMk (n • f.hom) (by
  have : A ◁ (n • f.hom) = n • (A ◁ f.hom) := (tensorLeft A).map_zsmul
  simp [act_hom, this])⟩

instance (M N : Mod C A) : AddCommGroup (M ⟶ N) :=
  (hom_injective M N).addCommGroup _ rfl (fun _ _ => rfl) (fun _ => rfl) (fun _ _ => rfl)
    (fun _ _ => rfl) (fun _ _ => rfl)

@[simp] theorem add_hom {M N : Mod C A} (f g : M ⟶ N) : (f + g).hom = f.hom + g.hom := rfl
@[simp] theorem zero_hom {M N : Mod C A} : (0 : M ⟶ N).hom = 0 := rfl

instance : Preadditive (Mod C A) where
  add_comp _ _ _ f g h := by ext; simp
  comp_add _ _ _ f g h := by ext; simp

variable (K : Type*) [CommRing K] [Linear K C] [MonoidalLinear K C]

instance (M N : Mod C A) : SMul K (M ⟶ N) := ⟨fun c f => homMk (c • f.hom) (by simp [act_hom])⟩

/-- The underlying morphism, as an additive map. -/
def homAdd (M N : Mod C A) : (M ⟶ N) →+ (M.X ⟶ N.X) := ⟨⟨homFun M N, rfl⟩, fun _ _ => rfl⟩

instance (M N : Mod C A) : Module K (M ⟶ N) :=
  (hom_injective M N).module K (homAdd M N) fun _ _ => rfl

@[simp] theorem smul_hom {M N : Mod C A} (c : K) (f : M ⟶ N) : (c • f).hom = c • f.hom := rfl

instance : Linear K (Mod C A) where
  smul_comp _ _ _ c f g := by ext; simp
  comp_smul _ _ _ f c g := by ext; simp

/-- The underlying morphism, as a linear map. -/
def homLin (M N : Mod C A) : (M ⟶ N) →ₗ[K] (M.X ⟶ N.X) :=
  { homAdd M N with map_smul' := fun _ _ => rfl }

instance [IsNoetherianRing K] [∀ X Y : C, Module.Finite K (X ⟶ Y)] (M N : Mod C A) :
    Module.Finite K (M ⟶ N) :=
  Module.Finite.of_injective (homLin K M N) (hom_injective M N)

omit [Preadditive C] [MonoidalPreadditive C] in
/-- **Maschke's theorem.** Modules over a separable algebra in a regular category form a regular
category. -/
theorem Separable.regular (hA : Separable A) (hC : RegularLinear.Regular C) :
    RegularLinear.Regular (Mod C A) := by
  obtain ⟨σ, h1, h2, h3⟩ := hA
  intro M N f
  obtain ⟨g, hg⟩ := hC f.hom
  refine ⟨homMk (avg σ g) (avg_linear h2 h3 g), Mod.hom_ext _ _ ?_⟩
  change f.hom ≫ avg σ g ≫ f.hom = f.hom
  rw [avg_comp, comp_avg, hg]
  have h4 := avg_comp (σ := σ) (𝟙 M.X) f
  rw [avg_id h1, Category.id_comp] at h4
  exact h4.symm

end Preadditive

instance [IsIdempotentComplete C] : IsIdempotentComplete (Mod C A) where
  idempotents_split M p hp := by
    obtain ⟨Y, i, e, h1, h2⟩ := IsIdempotentComplete.idempotents_split M.X p.hom
      (congrArg Mod.Hom.hom hp)
    have hi : i ≫ p.hom = i := by rw [← h2, ← Category.assoc, h1, Category.id_comp]
    have he : p.hom ≫ e = e := by rw [← h2, Category.assoc, h1, Category.comp_id]
    have key : A ◁ i ≫ act M ≫ p.hom = A ◁ i ≫ act M := by
      rw [act_hom, ← MonoidalCategory.whiskerLeft_comp_assoc, hi]
    have key' : A ◁ i ≫ act M ≫ e ≫ i = A ◁ i ≫ act M := by rw [h2, key]
    let N : Mod C A := ofAct Y (A ◁ i ≫ act M ≫ e)
      (by rw [← whisker_exchange_assoc, one_act_assoc, leftUnitor_naturality_assoc, h1,
        Category.comp_id])
      (by
        simp only [MonoidalCategory.whiskerLeft_comp, Category.assoc]
        rw [← whisker_exchange_assoc, mul_act_assoc]
        have e1 : A ◁ e ≫ A ◁ i ≫ act M ≫ e = act M ≫ e := by
          rw [← MonoidalCategory.whiskerLeft_comp_assoc, h2, ← act_hom_assoc, he]
        rw [e1]
        simp)
    have aN : act N = A ◁ i ≫ act M ≫ e := rfl
    refine ⟨N, homMk (M := N) (N := M) i ?_, homMk (M := M) (N := N) e ?_, ?_, ?_⟩
    · rw [aN, Category.assoc, Category.assoc, key']
    · rw [aN, ← MonoidalCategory.whiskerLeft_comp_assoc, h2, ← act_hom_assoc, he]
    · exact Mod.hom_ext _ _ h1
    · exact Mod.hom_ext _ _ h2

section Functors

variable (A : C) [MonObj A]

/-- The free module `A ⊗ X`. -/
def freeObj (X : C) : Mod C A :=
  ofAct (A ⊗ X) ((α_ A A X).inv ≫ μ[A] ▷ X)
    (by
      have : η[A] ▷ (A ⊗ X) ≫ (α_ A A X).inv ≫ μ[A] ▷ X =
          (α_ (𝟙_ C) A X).inv ≫ (η[A] ▷ A ≫ μ[A]) ▷ X := by monoidal
      rw [this, one_mul]; monoidal)
    (by
      have e1 : μ[A] ▷ (A ⊗ X) ≫ (α_ A A X).inv ≫ μ[A] ▷ X =
          (α_ (A ⊗ A) A X).inv ≫ (μ[A] ▷ A ≫ μ[A]) ▷ X := by monoidal
      rw [e1, MonObj.mul_assoc]; monoidal)

theorem act_freeObj (X : C) : act (freeObj A X) = (α_ A A X).inv ≫ μ[A] ▷ X := rfl

/-- The free module functor. -/
def free : C ⥤ Mod C A where
  obj := freeObj A
  map {X Y} f := homMk (M := freeObj A X) (N := freeObj A Y) (A ◁ f) (by
    rw [act_freeObj, act_freeObj, Category.assoc, ← whisker_exchange]
    change (α_ A A X).inv ≫ (A ⊗ A) ◁ f ≫ μ[A] ▷ Y = A ◁ (A ◁ f) ≫ (α_ A A Y).inv ≫ μ[A] ▷ Y
    monoidal)
  map_id X := Mod.hom_ext _ _ (MonoidalCategory.whiskerLeft_id _ _)
  map_comp f g := Mod.hom_ext _ _ (MonoidalCategory.whiskerLeft_comp _ _ _)

variable (L : C)

/-- The module `M ⊗ L`, with the action on the left factor. -/
def rightObj (M : Mod C A) : Mod C A :=
  ofAct (M.X ⊗ L) ((α_ A M.X L).inv ≫ act M ▷ L)
    (by
      have : η[A] ▷ (M.X ⊗ L) ≫ (α_ A M.X L).inv ≫ act M ▷ L =
          (α_ (𝟙_ C) M.X L).inv ≫ (η[A] ▷ M.X ≫ act M) ▷ L := by monoidal
      rw [this, one_act]; monoidal)
    (by
      have e1 : μ[A] ▷ (M.X ⊗ L) ≫ (α_ A M.X L).inv ≫ act M ▷ L =
          (α_ (A ⊗ A) M.X L).inv ≫ (μ[A] ▷ M.X ≫ act M) ▷ L := by monoidal
      rw [e1, mul_act]; monoidal)

theorem act_rightObj (M : Mod C A) :
    act (rightObj A L M) = (α_ A M.X L).inv ≫ act M ▷ L := rfl

/-- Tensoring modules with `L` on the right. -/
def right : Mod C A ⥤ Mod C A where
  obj := rightObj A L
  map {M N} f := homMk (M := rightObj A L M) (N := rightObj A L N) (f.hom ▷ L) (by
    rw [act_rightObj, act_rightObj, Category.assoc, ← comp_whiskerRight, act_hom]
    change (α_ A M.X L).inv ≫ (A ◁ f.hom ≫ act N) ▷ L =
      A ◁ (f.hom ▷ L) ≫ (α_ A N.X L).inv ≫ act N ▷ L
    monoidal)
  map_id M := Mod.hom_ext _ _ (MonoidalCategory.id_whiskerRight _ _)
  map_comp f g := Mod.hom_ext _ _ (MonoidalCategory.comp_whiskerRight _ _ _)

/-- An isomorphism of modules from an isomorphism that commutes with the actions. -/
def isoMk {M N : Mod C A} (e : M.X ≅ N.X) (h : act M ≫ e.hom = A ◁ e.hom ≫ act N) : M ≅ N where
  hom := homMk e.hom h
  inv := homMk e.inv (by
    rw [Iso.comp_inv_eq, Category.assoc, h, ← MonoidalCategory.whiskerLeft_comp_assoc,
      e.inv_hom_id, MonoidalCategory.whiskerLeft_id, Category.id_comp])
  hom_inv_id := Mod.hom_ext _ _ e.hom_inv_id
  inv_hom_id := Mod.hom_ext _ _ e.inv_hom_id

/-- `(A ⊗ X) ⊗ L` is the free module on `X ⊗ L`. -/
def rightFree (X : C) : (right A L).obj ((free A).obj X) ≅ (free A).obj (X ⊗ L) :=
  isoMk A (M := rightObj A L (freeObj A X)) (N := freeObj A (X ⊗ L)) (α_ A X L) (by
    rw [act_rightObj, act_freeObj, act_freeObj]
    change ((α_ A (A ⊗ X) L).inv ≫ ((α_ A A X).inv ≫ μ[A] ▷ X) ▷ L) ≫ (α_ A X L).hom =
      A ◁ (α_ A X L).hom ≫ (α_ A A (X ⊗ L)).inv ≫ μ[A] ▷ (X ⊗ L)
    monoidal)

/-- Tensoring with a self-dual object is its own adjoint. -/
def rightAdj [ExactPairing L L] : right A L ⊣ right A L :=
  Adjunction.mkOfUnitCounit
    { unit :=
        { app := fun M => homMk (M := M) (N := rightObj A L (rightObj A L M))
            ((ρ_ M.X).inv ≫ M.X ◁ η_ L L ≫ (α_ M.X L L).inv) (by
              rw [act_rightObj, act_rightObj]
              change act M ≫ (ρ_ M.X).inv ≫ M.X ◁ η_ L L ≫ (α_ M.X L L).inv =
                A ◁ ((ρ_ M.X).inv ≫ M.X ◁ η_ L L ≫ (α_ M.X L L).inv) ≫
                  (α_ A (M.X ⊗ L) L).inv ≫ ((α_ A M.X L).inv ≫ act M ▷ L) ▷ L
              rw [rightUnitor_inv_naturality_assoc, ← whisker_exchange_assoc]
              monoidal)
          naturality := fun M N f => Mod.hom_ext _ _ (by
            change f.hom ≫ (ρ_ N.X).inv ≫ N.X ◁ η_ L L ≫ (α_ N.X L L).inv =
              ((ρ_ M.X).inv ≫ M.X ◁ η_ L L ≫ (α_ M.X L L).inv) ≫ (f.hom ▷ L) ▷ L
            rw [rightUnitor_inv_naturality_assoc, ← whisker_exchange_assoc]
            monoidal) }
      counit :=
        { app := fun M => homMk (M := rightObj A L (rightObj A L M)) (N := M)
            ((α_ M.X L L).hom ≫ M.X ◁ ε_ L L ≫ (ρ_ M.X).hom) (by
              rw [act_rightObj, act_rightObj]
              change ((α_ A (M.X ⊗ L) L).inv ≫ ((α_ A M.X L).inv ≫ act M ▷ L) ▷ L) ≫
                (α_ M.X L L).hom ≫ M.X ◁ ε_ L L ≫ (ρ_ M.X).hom =
                A ◁ ((α_ M.X L L).hom ≫ M.X ◁ ε_ L L ≫ (ρ_ M.X).hom) ≫ act M
              have : (act M ▷ L) ▷ L ≫ (α_ M.X L L).hom ≫ M.X ◁ ε_ L L ≫ (ρ_ M.X).hom =
                  (α_ (A ⊗ M.X) L L).hom ≫ (A ⊗ M.X) ◁ ε_ L L ≫ (ρ_ (A ⊗ M.X)).hom ≫ act M := by
                rw [← rightUnitor_naturality, whisker_exchange_assoc]
                monoidal
              simp only [comp_whiskerRight, Category.assoc]
              rw [this]
              monoidal)
          naturality := fun M N f => Mod.hom_ext _ _ (by
            change (f.hom ▷ L) ▷ L ≫ (α_ N.X L L).hom ≫ N.X ◁ ε_ L L ≫ (ρ_ N.X).hom =
              ((α_ M.X L L).hom ≫ M.X ◁ ε_ L L ≫ (ρ_ M.X).hom) ≫ f.hom
            rw [Category.assoc, Category.assoc, ← rightUnitor_naturality, whisker_exchange_assoc]
            monoidal) }
      left_triangle := by
        ext M
        change ((ρ_ M.X).inv ≫ M.X ◁ η_ L L ≫ (α_ M.X L L).inv) ▷ L ≫ 𝟙 _ ≫
          (α_ (M.X ⊗ L) L L).hom ≫ (M.X ⊗ L) ◁ ε_ L L ≫ (ρ_ (M.X ⊗ L)).hom = 𝟙 _
        have : ((ρ_ M.X).inv ≫ M.X ◁ η_ L L ≫ (α_ M.X L L).inv) ▷ L ≫ 𝟙 _ ≫
          (α_ (M.X ⊗ L) L L).hom ≫ (M.X ⊗ L) ◁ ε_ L L ≫ (ρ_ (M.X ⊗ L)).hom =
            M.X ◁ ((λ_ L).inv ≫ (η_ L L ▷ L ≫ (α_ L L L).hom ≫ L ◁ ε_ L L) ≫ (ρ_ L).hom) := by
          monoidal
        rw [this, ExactPairing.evaluation_coevaluation]
        monoidal
      right_triangle := by
        ext M
        change ((ρ_ (M.X ⊗ L)).inv ≫ (M.X ⊗ L) ◁ η_ L L ≫ (α_ (M.X ⊗ L) L L).inv) ≫ 𝟙 _ ≫
          ((α_ M.X L L).hom ≫ M.X ◁ ε_ L L ≫ (ρ_ M.X).hom) ▷ L = 𝟙 _
        have : ((ρ_ (M.X ⊗ L)).inv ≫ (M.X ⊗ L) ◁ η_ L L ≫ (α_ (M.X ⊗ L) L L).inv) ≫ 𝟙 _ ≫
          ((α_ M.X L L).hom ≫ M.X ◁ ε_ L L ≫ (ρ_ M.X).hom) ▷ L =
            M.X ◁ ((ρ_ L).inv ≫ (L ◁ η_ L L ≫ (α_ L L L).inv ≫ ε_ L L ▷ L) ≫ (λ_ L).hom) := by
          monoidal
        rw [this, ExactPairing.coevaluation_evaluation]
        monoidal }

end Functors

/-! ## Dimensions -/

section Dimensions

variable [Preadditive C] [MonoidalPreadditive C]

instance (A : C) [MonObj A] : (free A).Additive where
  map_add {_ _ f g} := Mod.hom_ext _ _ (MonoidalPreadditive.whiskerLeft_add f g)

instance (A : C) [MonObj A] (L : C) : (right A L).Additive where
  map_add {_ _ f g} := Mod.hom_ext _ _ (MonoidalPreadditive.add_whiskerRight f.hom g.hom)

variable (K : Type*) [CommRing K] [Linear K C] [MonoidalLinear K C]

instance (A : C) [MonObj A] (L : C) : (right A L).Linear K where
  map_smul f c := Mod.hom_ext _ _ (MonoidalLinear.smul_whiskerRight c f.hom L)

/-- Module morphisms out of a free module are morphisms out of its generator. -/
theorem finrank_free (A : C) [MonObj A] (X : C) (M : Mod C A) :
    finrank K ((free A).obj X ⟶ M) = finrank K (X ⟶ M.X) := by
  refine LinearEquiv.finrank_eq
    { toFun := fun f => (λ_ X).inv ≫ η[A] ▷ X ≫ (show A ⊗ X ⟶ M.X from f.hom)
      invFun := fun g => homMk (M := freeObj A X) (A ◁ g ≫ act M) ?_
      map_add' := fun f g => ?_
      map_smul' := fun c f => ?_
      left_inv := fun f => ?_
      right_inv := fun g => ?_ }
  · change (λ_ X).inv ≫ η[A] ▷ X ≫ (f.hom + g.hom) = _
    rw [Preadditive.comp_add, Preadditive.comp_add]
  · change (λ_ X).inv ≫ η[A] ▷ X ≫ (c • f.hom) = _
    rw [Linear.comp_smul, Linear.comp_smul]; rfl
  · rw [act_freeObj]
    change ((α_ A A X).inv ≫ μ[A] ▷ X) ≫ A ◁ g ≫ act M = A ◁ (A ◁ g ≫ act M) ≫ act M
    rw [Category.assoc, ← whisker_exchange_assoc, mul_act]
    monoidal
  · refine Mod.hom_ext _ _ ?_
    change A ◁ ((λ_ X).inv ≫ η[A] ▷ X ≫ (show A ⊗ X ⟶ M.X from f.hom)) ≫ act M = f.hom
    have e1 : act (freeObj A X) ≫ f.hom = A ◁ (show A ⊗ X ⟶ M.X from f.hom) ≫ act M := act_hom f
    simp only [MonoidalCategory.whiskerLeft_comp, Category.assoc]
    rw [← e1, act_freeObj]
    have e2 : A ◁ (λ_ X).inv ≫ A ◁ (η[A] ▷ X) ≫ (α_ A A X).inv ≫ μ[A] ▷ X = 𝟙 (A ⊗ X) := by
      have : A ◁ (λ_ X).inv ≫ A ◁ (η[A] ▷ X) ≫ (α_ A A X).inv ≫ μ[A] ▷ X =
        ((ρ_ A).inv ≫ A ◁ η[A] ≫ μ[A]) ▷ X := by monoidal
      rw [this, MonObj.mul_one, Iso.inv_hom_id, MonoidalCategory.id_whiskerRight]
    have e3 := congrArg (· ≫ (show A ⊗ X ⟶ M.X from f.hom)) e2
    simp only [Category.assoc, Category.id_comp] at e3 ⊢
    exact e3
  · change (λ_ X).inv ≫ η[A] ▷ X ≫ A ◁ g ≫ act M = g
    rw [← whisker_exchange_assoc, one_act, leftUnitor_naturality, Iso.inv_hom_id_assoc]

end Dimensions

end CategoryTheory.SeparableAlgebra
