import HeckeTemperleyLieb.ClosureTrace
import HeckeTemperleyLieb.ClaspEntry

/-!
# Nested cups and caps on cables

A cable of `n` strands is its own dual, with nested cups and caps (`NCup`). `exists_ncup` builds them by adding one strand at a
time, with

* the two zigzag identities;
* closing the last `n` strands is one nested cup followed by one nested cap (`cl`);
* the entries under the fibre functor `ρ` at constant words, which are `0` or `1`.

-- Ref: [habiro2000] §2.
-/

open CategoryTheory MonoidalCategory

namespace QOU.HeckeTemperleyLieb.RingAround

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C]

/-- The cup `v` inside the cup `u`. -/
def nestU {Y Y' A B : C} (u : 𝟙_ C ⟶ Y ⊗ Y') (v : 𝟙_ C ⟶ A ⊗ B) : 𝟙_ C ⟶ (Y ⊗ A) ⊗ (B ⊗ Y') :=
  u ≫ Y ◁ ((λ_ Y').inv ≫ v ▷ Y' ≫ (α_ A B Y').hom) ≫ (α_ Y A (B ⊗ Y')).inv

/-- The cap `f` inside the cap `e`. -/
def nestE {Y Y' A B : C} (e : Y ⊗ Y' ⟶ 𝟙_ C) (f : A ⊗ B ⟶ 𝟙_ C) : (Y ⊗ A) ⊗ (B ⊗ Y') ⟶ 𝟙_ C :=
  (α_ Y A (B ⊗ Y')).hom ≫ Y ◁ ((α_ A B Y').inv ≫ f ▷ Y' ≫ (λ_ Y').hom) ≫ e

/-- Closing the factor `Y` with a cup and a cap. -/
def cl {Y Y' : C} (u : 𝟙_ C ⟶ Y ⊗ Y') (e : Y ⊗ Y' ⟶ 𝟙_ C) {W W' : C} (g : W ⊗ Y ⟶ W' ⊗ Y) : W ⟶ W' :=
  (ρ_ W).inv ≫ W ◁ u ≫ (α_ W Y Y').inv ≫ g ▷ Y' ≫ (α_ W' Y Y').hom ≫ W' ◁ e ≫ (ρ_ W').hom

theorem cl_eq_ptr {I : C} (η : 𝟙_ C ⟶ I ⊗ I) (ε : I ⊗ I ⟶ 𝟙_ C) {W W' : C} (g : W ⊗ I ⟶ W' ⊗ I) :
    cl η ε g = ptr η ε g := by unfold cl ptr; monoidal

theorem cl_nest {Y Y' A B : C} (u : 𝟙_ C ⟶ Y ⊗ Y') (v : 𝟙_ C ⟶ A ⊗ B) (e : Y ⊗ Y' ⟶ 𝟙_ C) (f : A ⊗ B ⟶ 𝟙_ C)
    {W W' : C} (g : W ⊗ (Y ⊗ A) ⟶ W' ⊗ (Y ⊗ A)) :
    cl (nestU u v) (nestE e f) g = cl u e (cl v f ((α_ W Y A).hom ≫ g ≫ (α_ W' Y A).inv)) := by
  unfold cl nestU nestE; monoidal

theorem zig_nest {Y Y' A B : C} {u' : 𝟙_ C ⟶ Y' ⊗ Y} {e : Y ⊗ Y' ⟶ 𝟙_ C} {v' : 𝟙_ C ⟶ B ⊗ A} {f : A ⊗ B ⟶ 𝟙_ C}
    (h1 : Y ◁ u' ⊗≫ e ▷ Y = (ρ_ Y).hom ≫ (λ_ Y).inv) (h2 : A ◁ v' ⊗≫ f ▷ A = (ρ_ A).hom ≫ (λ_ A).inv) :
    (Y ⊗ A) ◁ nestU v' u' ⊗≫ nestE e f ▷ (Y ⊗ A) = (ρ_ (Y ⊗ A)).hom ≫ (λ_ (Y ⊗ A)).inv := by
  unfold nestU nestE
  calc _ = 𝟙 _ ⊗≫ Y ◁ (A ◁ v') ⊗≫ Y ◁ ((A ⊗ B) ◁ u' ≫ f ▷ (Y' ⊗ Y)) ▷ A ⊗≫ e ▷ (Y ⊗ A) ⊗≫ 𝟙 _ := by monoidal
    _ = 𝟙 _ ⊗≫ Y ◁ (A ◁ v' ⊗≫ f ▷ A) ⊗≫ (Y ◁ u' ⊗≫ e ▷ Y) ▷ A ⊗≫ 𝟙 _ := by rw [whisker_exchange]; monoidal
    _ = _ := by rw [h1, h2]; monoidal

theorem zag_nest {Y Y' A B : C} {u : 𝟙_ C ⟶ Y ⊗ Y'} {e' : Y' ⊗ Y ⟶ 𝟙_ C} {v : 𝟙_ C ⟶ A ⊗ B} {f' : B ⊗ A ⟶ 𝟙_ C}
    (h1 : u ▷ Y ⊗≫ Y ◁ e' = (λ_ Y).hom ≫ (ρ_ Y).inv) (h2 : v ▷ A ⊗≫ A ◁ f' = (λ_ A).hom ≫ (ρ_ A).inv) :
    nestU u v ▷ (Y ⊗ A) ⊗≫ (Y ⊗ A) ◁ nestE f' e' = (λ_ (Y ⊗ A)).hom ≫ (ρ_ (Y ⊗ A)).inv := by
  unfold nestU nestE
  calc _ = 𝟙 _ ⊗≫ u ▷ Y ▷ A ⊗≫ Y ◁ (v ▷ (Y' ⊗ Y) ≫ (A ⊗ B) ◁ e') ▷ A ⊗≫ Y ◁ A ◁ f' ⊗≫ 𝟙 _ := by monoidal
    _ = 𝟙 _ ⊗≫ (u ▷ Y ⊗≫ Y ◁ e') ▷ A ⊗≫ Y ◁ (v ▷ A ⊗≫ A ◁ f') ⊗≫ 𝟙 _ := by rw [← whisker_exchange]; monoidal
    _ = _ := by rw [h1, h2]; monoidal

/-! ## Turning a factor around -/

/-- `k : X ⟶ X ⊗ M` turned to `X' ⊗ X ⟶ M`. -/
def turnK {X X' M : C} (e' : X' ⊗ X ⟶ 𝟙_ C) (k : X ⟶ X ⊗ M) : X' ⊗ X ⟶ M :=
  X' ◁ k ≫ (α_ X' X M).inv ≫ e' ▷ M ≫ (λ_ M).hom

/-- `h : X ⊗ M ⟶ X` turned to `M ⟶ X' ⊗ X`. -/
def turnH {X X' M : C} (u' : 𝟙_ C ⟶ X' ⊗ X) (h : X ⊗ M ⟶ X) : M ⟶ X' ⊗ X :=
  (λ_ M).inv ≫ u' ▷ M ≫ (α_ X' X M).hom ≫ X' ◁ h

/-- Closing the first factor on the left. -/
def lcl {X X' W W' : C} (u : 𝟙_ C ⟶ X ⊗ X') (e : X ⊗ X' ⟶ 𝟙_ C) (g : X' ⊗ W ⟶ X' ⊗ W') : W ⟶ W' :=
  (λ_ W).inv ≫ u ▷ W ≫ (α_ X X' W).hom ≫ X ◁ g ≫ (α_ X X' W').inv ≫ e ▷ W' ≫ (λ_ W').hom

theorem lcl_nest {Y Y' A B W W' : C} (u : 𝟙_ C ⟶ Y ⊗ Y') (v : 𝟙_ C ⟶ A ⊗ B) (e : Y ⊗ Y' ⟶ 𝟙_ C) (f : A ⊗ B ⟶ 𝟙_ C)
    (g : (B ⊗ Y') ⊗ W ⟶ (B ⊗ Y') ⊗ W') :
    lcl (nestU u v) (nestE e f) g = lcl u e (lcl v f ((α_ B Y' W).inv ≫ g ≫ (α_ B Y' W').hom)) := by
  unfold lcl nestU nestE; monoidal

/-- Closing on the left and on the right commute. -/
theorem ptr_lcl {I X X' W W' : C} (η : 𝟙_ C ⟶ I ⊗ I) (ε : I ⊗ I ⟶ 𝟙_ C) (u : 𝟙_ C ⟶ X ⊗ X') (e : X ⊗ X' ⟶ 𝟙_ C)
    (g : X' ⊗ (W ⊗ I) ⟶ X' ⊗ (W' ⊗ I)) :
    ptr η ε (lcl u e g) = lcl u e (ptr η ε ((α_ X' W I).hom ≫ g ≫ (α_ X' W' I).inv)) := by
  unfold ptr lcl
  calc _ = 𝟙 _ ⊗≫ (𝟙_ C ◁ (W ◁ η) ≫ u ▷ (W ⊗ (I ⊗ I))) ⊗≫ X ◁ g ▷ I ⊗≫ (e ▷ (W' ⊗ (I ⊗ I)) ≫ 𝟙_ C ◁ (W' ◁ ε)) ⊗≫ 𝟙 _ := by monoidal
    _ = _ := by rw [whisker_exchange u (W ◁ η), ← whisker_exchange e (W' ◁ ε)]; monoidal

theorem lcl_unit {W W' : C} (g : 𝟙_ C ⊗ W ⟶ 𝟙_ C ⊗ W') :
    lcl (λ_ (𝟙_ C)).inv (λ_ (𝟙_ C)).hom g = (λ_ W).inv ≫ g ≫ (λ_ W').hom := by
  have : g = (λ_ W).hom ≫ ((λ_ W).inv ≫ g ≫ (λ_ W').hom) ≫ (λ_ W').inv := by simp
  rw [this]; unfold lcl; monoidal

theorem turn_eq {X X' M : C} {u : 𝟙_ C ⟶ X ⊗ X'} {e : X ⊗ X' ⟶ 𝟙_ C} {u' : 𝟙_ C ⟶ X' ⊗ X} {e' : X' ⊗ X ⟶ 𝟙_ C}
    (h1 : X ◁ u' ⊗≫ e ▷ X = (ρ_ X).hom ≫ (λ_ X).inv) (h2 : u ▷ X ⊗≫ X ◁ e' = (λ_ X).hom ≫ (ρ_ X).inv)
    (k : X ⟶ X ⊗ M) (p : M ⟶ M) (h : X ⊗ M ⟶ X) :
    k ≫ X ◁ p ≫ h = lcl u e (turnK e' k ≫ p ≫ turnH u' h) := by
  have ek : (λ_ X).inv ≫ u ▷ X ≫ (α_ X X' X).hom ≫ X ◁ turnK e' k = k := by
    unfold turnK
    calc _ = 𝟙 _ ⊗≫ (u ▷ X ≫ (X ⊗ X') ◁ k) ⊗≫ X ◁ e' ▷ M ⊗≫ 𝟙 _ := by monoidal
      _ = 𝟙 _ ⊗≫ k ⊗≫ (u ▷ X ⊗≫ X ◁ e') ▷ M ⊗≫ 𝟙 _ := by rw [← whisker_exchange]; monoidal
      _ = _ := by rw [h2]; monoidal
  have eh : X ◁ turnH u' h ≫ (α_ X X' X).inv ≫ e ▷ X ≫ (λ_ X).hom = h := by
    unfold turnH
    calc _ = 𝟙 _ ⊗≫ X ◁ u' ▷ M ⊗≫ ((X ⊗ X') ◁ h ≫ e ▷ X) ⊗≫ 𝟙 _ := by monoidal
      _ = 𝟙 _ ⊗≫ (X ◁ u' ⊗≫ e ▷ X) ▷ M ⊗≫ h ⊗≫ 𝟙 _ := by rw [whisker_exchange]; monoidal
      _ = _ := by rw [h1]; monoidal
  unfold lcl
  rw [MonoidalCategory.whiskerLeft_comp, MonoidalCategory.whiskerLeft_comp]
  simp only [Category.assoc]
  rw [eh]
  conv_lhs => rw [← ek]
  simp only [Category.assoc]

/-- Closing `Y` after a morphism that bends to `p`. -/
theorem cl_bend {X Y Y' : C} (u : 𝟙_ C ⟶ Y ⊗ Y') (e : Y ⊗ Y' ⟶ 𝟙_ C) (c f f' : X ⊗ Y ⟶ X ⊗ Y) (p : Y ⊗ Y' ⟶ Y ⊗ Y')
    (h : bend e f' = act p ≫ bend e f) :
    cl u e (c ≫ f') = ((((ρ_ X).inv ≫ X ◁ u) ≫ (α_ X Y Y').inv) ≫ c ▷ Y') ≫ (α_ X Y Y').hom ≫ X ◁ p ≫
      (((α_ X Y Y').inv ≫ f ▷ Y') ≫ (α_ X Y Y').hom) ≫ X ◁ e ≫ (ρ_ X).hom := by
  have h1 : cl u e (c ≫ f') = ((((ρ_ X).inv ≫ X ◁ u) ≫ (α_ X Y Y').inv) ≫ c ▷ Y') ≫ bend e f' := by
    unfold cl bend; monoidal
  rw [h1, h]; unfold act bend; monoidal

end QOU.HeckeTemperleyLieb.RingAround
