import HeckeTemperleyLieb.RingAroundStrands
import Mathlib.Algebra.Polynomial.AlgebraMap

/-!
# Moves for the Borromean rings in a braided category

`X`, `Y`, `Z` are objects of a braided monoidal category and `I` has a cup `η` and a cap `ε`.

* `step_cube`: the braid `(σ₁σ₂⁻¹)³` on `X`, `Y`, `Z` is the commutator of the double crossings of `X`, `Y` and of
  `Y`, `Z`.
* `ptr`: closing the last strand `I`. `ptr_slide`: a closed strand can be pulled across another object.
* `mono_tensor_right`: the double crossing of `Y` with `Z ⊗ I`.
* `ptr_conj_bend`: let `f` be an endomorphism of `X ⊗ Y`, conjugated by the double crossing of `Y` with a strand `I` that is then
  closed. After `Y` is bent down with any cap `e : Y ⊗ Y' ⟶ 1`, the closed strand is a ring around `Y ⊗ Y'`.

-- Ref: [habiro2000] §7; [kauffman-lins1994] ch. 9.
-/

open CategoryTheory MonoidalCategory

namespace QOU.HeckeTemperleyLieb.RingAround

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C] {I : C}

/-- The inverse of the double crossing. -/
def monoInv (W I : C) : W ⊗ I ⟶ W ⊗ I := (β_ I W).inv ≫ (β_ W I).inv

@[reassoc (attr := simp)] theorem mono_inv (W I : C) : mono W I ≫ monoInv W I = 𝟙 _ := by simp [mono, monoInv]
@[reassoc (attr := simp)] theorem inv_mono (W I : C) : monoInv W I ≫ mono W I = 𝟙 _ := by simp [mono, monoInv]

/-- `σ₁ σ₂⁻¹` on three objects. -/
def step (X Y Z : C) : (X ⊗ Y) ⊗ Z ⟶ (Y ⊗ Z) ⊗ X :=
  (β_ X Y).hom ▷ Z ≫ (α_ Y X Z).hom ≫ Y ◁ (β_ Z X).inv ≫ (α_ Y Z X).inv

/-- A morphism of `X ⊗ Y` slides through a strand `Z` that crosses over both. -/
theorem slide_over (Z : C) {X Y : C} (f : X ⊗ Y ⟶ X ⊗ Y) :
    (β_ Z X).inv ▷ Y ⊗≫ Z ◁ f ⊗≫ (β_ Z X).hom ▷ Y ⊗≫ X ◁ (β_ Z Y).hom =
      ⊗𝟙.hom ≫ X ◁ (β_ Z Y).hom ⊗≫ f ▷ Z ⊗≫ 𝟙 (X ⊗ Y ⊗ Z) := by
  have h := BraidedCategory.braiding_naturality_right Z f
  rw [BraidedCategory.braiding_tensor_right_hom] at h
  calc _ = (β_ Z X).inv ▷ Y ⊗≫ (Z ◁ f ≫ (α_ Z X Y).inv ≫ (β_ Z X).hom ▷ Y ≫ (α_ X Z Y).hom ≫ X ◁ (β_ Z Y).hom ≫
        (α_ X Y Z).inv) ⊗≫ 𝟙 _ := by monoidal
    _ = ((β_ Z X).inv ≫ (β_ Z X).hom) ▷ Y ⊗≫ X ◁ (β_ Z Y).hom ⊗≫ f ▷ Z ⊗≫ 𝟙 _ := by rw [h]; monoidal
    _ = _ := by rw [Iso.inv_hom_id]; monoidal

/-- **`(σ₁σ₂⁻¹)³ = [σ₁², σ₂²]`** on three objects. -/
theorem step_cube (X Y Z : C) : step X Y Z ≫ step Y Z X ≫ step Z X Y =
    mono X Y ▷ Z ⊗≫ X ◁ mono Y Z ⊗≫ monoInv X Y ▷ Z ⊗≫ X ◁ monoInv Y Z ⊗≫ 𝟙 ((X ⊗ Y) ⊗ Z) := by
  have h1 : Y ◁ (β_ Z X).inv ⊗≫ (β_ Y Z).hom ▷ X =
      ⊗𝟙.hom ≫ (β_ Y X).hom ▷ Z ⊗≫ X ◁ (β_ Y Z).hom ⊗≫ (β_ Z X).inv ▷ Y ⊗≫ Z ◁ (β_ Y X).inv ⊗≫ 𝟙 _ := by
    have h := BraidedCategory.braiding_naturality_right Y (β_ Z X).inv
    rw [BraidedCategory.braiding_tensor_right_hom, BraidedCategory.braiding_tensor_right_hom] at h
    calc _ = (Y ◁ (β_ Z X).inv ≫ (α_ Y Z X).inv ≫ (β_ Y Z).hom ▷ X ≫ (α_ Z Y X).hom ≫ Z ◁ (β_ Y X).hom ≫
          (α_ Z X Y).inv) ⊗≫ Z ◁ (β_ Y X).inv ⊗≫ 𝟙 _ := by
            simp only [monoidalComp, MonoidalCoherence.iso]; simp
      _ = _ := by rw [h]; monoidal
  have h2 := slide_over Z (monoInv X Y)
  calc _ = (β_ X Y).hom ▷ Z ⊗≫ (Y ◁ (β_ Z X).inv ⊗≫ (β_ Y Z).hom ▷ X) ⊗≫ Z ◁ (β_ X Y).inv ⊗≫ (β_ Z X).hom ▷ Y ⊗≫
        X ◁ (β_ Y Z).inv ⊗≫ 𝟙 _ := by unfold step; monoidal
    _ = mono X Y ▷ Z ⊗≫ X ◁ (β_ Y Z).hom ⊗≫ ((β_ Z X).inv ▷ Y ⊗≫ Z ◁ monoInv X Y ⊗≫ (β_ Z X).hom ▷ Y ⊗≫
        X ◁ (β_ Z Y).hom) ⊗≫ X ◁ monoInv Y Z ⊗≫ 𝟙 _ := by
          rw [h1]; unfold mono monoInv
          have h3 : X ◁ (β_ Y Z).inv = X ◁ (β_ Z Y).hom ≫ X ◁ (β_ Z Y).inv ≫ X ◁ (β_ Y Z).inv := by simp
          rw [h3]; monoidal
    _ = _ := by rw [h2]; unfold mono; monoidal

/-- Closing the last strand. -/
def ptr (η : 𝟙_ C ⟶ I ⊗ I) (ε : I ⊗ I ⟶ 𝟙_ C) {W W' : C} (h : W ⊗ I ⟶ W' ⊗ I) : W ⟶ W' :=
  𝟙 _ ⊗≫ W ◁ η ⊗≫ h ▷ I ⊗≫ W' ◁ ε ⊗≫ 𝟙 _

variable (η : 𝟙_ C ⟶ I ⊗ I) (ε : I ⊗ I ⟶ 𝟙_ C)

omit [BraidedCategory C] in
theorem ptr_comp_left {W W' W'' : C} (f : W ⟶ W') (h : W' ⊗ I ⟶ W'' ⊗ I) : ptr η ε (f ▷ I ≫ h) = f ≫ ptr η ε h := by
  unfold ptr
  calc _ = 𝟙 _ ⊗≫ (W ◁ η ≫ f ▷ (I ⊗ I)) ⊗≫ h ▷ I ⊗≫ W'' ◁ ε ⊗≫ 𝟙 _ := by monoidal
    _ = _ := by rw [whisker_exchange]; monoidal

omit [BraidedCategory C] in
theorem ptr_comp_right {W W' W'' : C} (h : W ⊗ I ⟶ W' ⊗ I) (f : W' ⟶ W'') : ptr η ε (h ≫ f ▷ I) = ptr η ε h ≫ f := by
  unfold ptr
  calc _ = 𝟙 _ ⊗≫ W ◁ η ⊗≫ h ▷ I ⊗≫ (f ▷ (I ⊗ I) ≫ W'' ◁ ε) ⊗≫ 𝟙 _ := by monoidal
    _ = _ := by rw [← whisker_exchange]; monoidal

/-- The cup slides through a strand `Z`. -/
theorem cup_slide (Z : C) : Z ◁ η ⊗≫ (β_ Z I).hom ▷ I = ⊗𝟙.hom ≫ η ▷ Z ⊗≫ I ◁ (β_ Z I).inv ⊗≫ 𝟙 _ := by
  have h := BraidedCategory.braiding_naturality_right Z η
  rw [BraidedCategory.braiding_tensor_right_hom, braiding_tensorUnit_right] at h
  calc _ = (Z ◁ η ≫ (α_ Z I I).inv ≫ (β_ Z I).hom ▷ I ≫ (α_ I Z I).hom ≫ I ◁ (β_ Z I).hom ≫ (α_ I I Z).inv) ⊗≫
        I ◁ (β_ Z I).inv ⊗≫ 𝟙 _ := by simp only [monoidalComp, MonoidalCoherence.iso]; simp
    _ = _ := by rw [h]; monoidal

/-- The cap slides through a strand `Z`. -/
theorem cap_slide (Z : C) : (β_ Z I).inv ▷ I ⊗≫ Z ◁ ε = ⊗𝟙.hom ≫ I ◁ (β_ Z I).hom ⊗≫ ε ▷ Z ⊗≫ 𝟙 _ := by
  have h := BraidedCategory.braiding_naturality_right Z ε
  rw [BraidedCategory.braiding_tensor_right_hom, braiding_tensorUnit_right] at h
  have h' : Z ◁ ε = ((α_ Z I I).inv ≫ (β_ Z I).hom ▷ I ≫ (α_ I Z I).hom ≫ I ◁ (β_ Z I).hom ≫ (α_ I I Z).inv) ≫
      ε ▷ Z ≫ (λ_ Z).hom ≫ (ρ_ Z).inv := by
    rw [← Category.assoc, ← h]; simp
  rw [h']; simp only [monoidalComp, MonoidalCoherence.iso]; simp

/-- **A closed strand can be pulled across `Z`.** -/
theorem ptr_slide (Z : C) {W : C} (h : W ⊗ I ⟶ W ⊗ I) :
    ptr η ε (W := W ⊗ Z) (W' := W ⊗ Z)
      ((α_ W Z I).hom ≫ W ◁ (β_ Z I).hom ≫ (α_ W I Z).inv ≫ h ▷ Z ≫ (α_ W I Z).hom ≫ W ◁ (β_ Z I).inv ≫
        (α_ W Z I).inv) = ptr η ε h ▷ Z := by
  unfold ptr
  calc _ = 𝟙 _ ⊗≫ W ◁ (Z ◁ η ⊗≫ (β_ Z I).hom ▷ I) ⊗≫ h ▷ Z ▷ I ⊗≫ W ◁ ((β_ Z I).inv ▷ I ⊗≫ Z ◁ ε) ⊗≫ 𝟙 _ := by monoidal
    _ = 𝟙 _ ⊗≫ W ◁ η ▷ Z ⊗≫ ((W ⊗ I) ◁ (β_ Z I).inv ≫ h ▷ (Z ⊗ I)) ⊗≫ W ◁ I ◁ (β_ Z I).hom ⊗≫ W ◁ ε ▷ Z ⊗≫ 𝟙 _ := by
      rw [cup_slide, cap_slide]; monoidal
    _ = 𝟙 _ ⊗≫ W ◁ η ▷ Z ⊗≫ h ▷ (I ⊗ Z) ⊗≫ W ◁ I ◁ ((β_ Z I).inv ≫ (β_ Z I).hom) ⊗≫ W ◁ ε ▷ Z ⊗≫ 𝟙 _ := by
      rw [whisker_exchange]; monoidal
    _ = _ := by rw [Iso.inv_hom_id]; monoidal

/-- The double crossing of `Y` with `Z ⊗ I`: first with `Z`, then with `I` pulled next to `Y`. -/
theorem mono_tensor_right (Y Z I : C) : mono Y (Z ⊗ I) =
    𝟙 _ ⊗≫ mono Y Z ▷ I ⊗≫ Y ◁ (β_ Z I).hom ⊗≫ mono Y I ▷ Z ⊗≫ Y ◁ (β_ Z I).inv ⊗≫ 𝟙 _ := by
  have h := BraidedCategory.braiding_naturality_right Z (mono Y I)
  rw [BraidedCategory.braiding_tensor_right_hom] at h
  have h' : (β_ Z Y).hom ▷ I ⊗≫ Y ◁ (β_ Z I).hom ⊗≫ mono Y I ▷ Z ⊗≫ Y ◁ (β_ Z I).inv ⊗≫ 𝟙 ((Y ⊗ Z) ⊗ I) =
      ⊗𝟙.hom ≫ Z ◁ mono Y I ⊗≫ (β_ Z Y).hom ▷ I ⊗≫ 𝟙 _ := by
    calc _ = 𝟙 _ ⊗≫ (((α_ Z Y I).inv ≫ (β_ Z Y).hom ▷ I ≫ (α_ Y Z I).hom ≫ Y ◁ (β_ Z I).hom ≫ (α_ Y I Z).inv) ≫
          mono Y I ▷ Z) ⊗≫ Y ◁ (β_ Z I).inv ⊗≫ 𝟙 _ := by monoidal
      _ = 𝟙 _ ⊗≫ Z ◁ mono Y I ⊗≫ (β_ Z Y).hom ▷ I ⊗≫ Y ◁ ((β_ Z I).hom ≫ (β_ Z I).inv) ⊗≫ 𝟙 _ := by
        rw [← h]; monoidal
      _ = _ := by rw [Iso.hom_inv_id]; monoidal
  calc _ = 𝟙 _ ⊗≫ (β_ Y Z).hom ▷ I ⊗≫ Z ◁ mono Y I ⊗≫ (β_ Z Y).hom ▷ I ⊗≫ 𝟙 _ := by
        unfold mono; rw [BraidedCategory.braiding_tensor_left_hom, BraidedCategory.braiding_tensor_right_hom]; monoidal
    _ = 𝟙 _ ⊗≫ (β_ Y Z).hom ▷ I ⊗≫ ((β_ Z Y).hom ▷ I ⊗≫ Y ◁ (β_ Z I).hom ⊗≫ mono Y I ▷ Z ⊗≫ Y ◁ (β_ Z I).inv ⊗≫
        𝟙 ((Y ⊗ Z) ⊗ I)) ⊗≫ 𝟙 _ := by rw [h']; monoidal
    _ = _ := by unfold mono; monoidal

/-- `f ↦` the closed strand `I` in `mono ≫ f ≫ mono⁻¹`. -/
def adj {X Y : C} (f : X ⊗ Y ⟶ X ⊗ Y) : X ⊗ Y ⟶ X ⊗ Y :=
  ptr η ε (𝟙 _ ⊗≫ X ◁ mono Y I ⊗≫ f ▷ I ⊗≫ X ◁ monoInv Y I ⊗≫ 𝟙 _)

/-- **The closed strand becomes a ring around `Y ⊗ Y'`** when `Y` is bent down with a cap `e`. -/
theorem adj_bend {X Y Y' : C} (f : X ⊗ Y ⟶ X ⊗ Y) (e : Y ⊗ Y' ⟶ 𝟙_ C) :
    adj η ε f ▷ Y' ⊗≫ X ◁ e = 𝟙 _ ⊗≫ X ◁ ringAt η ε (Y ⊗ Y') ⊗≫ f ▷ Y' ⊗≫ X ◁ e := by
  -- the cap `e` slides over and under a strand
  have s1 : Y ◁ (β_ I Y').hom ⊗≫ e ▷ I = 𝟙 (Y ⊗ I ⊗ Y') ⊗≫ (β_ I Y).inv ▷ Y' ⊗≫ I ◁ e ⊗≫ 𝟙 (𝟙_ C ⊗ I) := by
    have h := BraidedCategory.braiding_naturality_right I e
    rw [BraidedCategory.braiding_tensor_right_hom, braiding_tensorUnit_right] at h
    calc _ = ⊗𝟙.hom ≫ (β_ I Y).inv ▷ Y' ⊗≫ (((α_ I Y Y').inv ≫ (β_ I Y).hom ▷ Y' ≫ (α_ Y I Y').hom ≫
          Y ◁ (β_ I Y').hom ≫ (α_ Y Y' I).inv) ≫ e ▷ I) ⊗≫ 𝟙 _ := by
            simp only [monoidalComp, MonoidalCoherence.iso]; simp
      _ = _ := by rw [← h]; monoidal
  have s2 : (β_ Y I).hom ▷ Y' ⊗≫ I ◁ e = ⊗𝟙.hom ≫ Y ◁ (β_ Y' I).inv ⊗≫ e ▷ I ⊗≫ 𝟙 _ := by
    have h := BraidedCategory.braiding_naturality_left e I
    rw [BraidedCategory.braiding_tensor_left_hom, braiding_tensorUnit_left] at h
    calc _ = ⊗𝟙.hom ≫ Y ◁ (β_ Y' I).inv ⊗≫ (((α_ Y Y' I).hom ≫ Y ◁ (β_ Y' I).hom ≫ (α_ Y I Y').inv ≫
          (β_ Y I).hom ▷ Y' ≫ (α_ I Y Y').hom) ≫ I ◁ e) ⊗≫ 𝟙 _ := by
            simp only [monoidalComp, MonoidalCoherence.iso]; simp
      _ = _ := by rw [← h]; monoidal
  -- the two ways to cap off agree
  have key : 𝟙 _ ⊗≫ monoInv Y I ▷ I ▷ Y' ⊗≫ Y ◁ ε ▷ Y' ⊗≫ e =
      𝟙 (((Y ⊗ I) ⊗ I) ⊗ Y') ⊗≫ Y ◁ I ◁ (β_ Y' I).inv ⊗≫ Y ◁ (β_ I Y').hom ▷ I ⊗≫ (Y ⊗ Y') ◁ ε ⊗≫ e := by
    calc _ = 𝟙 _ ⊗≫ (β_ I Y).inv ▷ I ▷ Y' ⊗≫ ((β_ Y I).inv ▷ I ⊗≫ Y ◁ ε) ▷ Y' ⊗≫ e := by unfold monoInv; monoidal
      _ = 𝟙 _ ⊗≫ (β_ I Y).inv ▷ I ▷ Y' ⊗≫ I ◁ (β_ Y I).hom ▷ Y' ⊗≫ (ε ▷ (Y ⊗ Y') ≫ 𝟙_ C ◁ e) ⊗≫ 𝟙 (𝟙_ C) := by
        rw [cap_slide]; monoidal
      _ = 𝟙 _ ⊗≫ (β_ I Y).inv ▷ I ▷ Y' ⊗≫ I ◁ ((β_ Y I).hom ▷ Y' ⊗≫ I ◁ e) ⊗≫ ε ⊗≫ 𝟙 (𝟙_ C) := by
        rw [← whisker_exchange]; monoidal
      _ = 𝟙 _ ⊗≫ ((β_ I Y).inv ▷ (I ⊗ Y') ≫ (I ⊗ Y) ◁ (β_ Y' I).inv) ⊗≫ I ◁ e ▷ I ⊗≫ ε ⊗≫ 𝟙 (𝟙_ C) := by
        rw [s2]; monoidal
      _ = 𝟙 _ ⊗≫ Y ◁ I ◁ (β_ Y' I).inv ⊗≫ (𝟙 (Y ⊗ I ⊗ Y') ⊗≫ (β_ I Y).inv ▷ Y' ⊗≫ I ◁ e ⊗≫ 𝟙 (𝟙_ C ⊗ I)) ▷ I ⊗≫
          ε ⊗≫ 𝟙 (𝟙_ C) := by rw [← whisker_exchange]; monoidal
      _ = 𝟙 _ ⊗≫ Y ◁ I ◁ (β_ Y' I).inv ⊗≫ Y ◁ (β_ I Y').hom ▷ I ⊗≫ (e ▷ (I ⊗ I) ≫ 𝟙_ C ◁ ε) ⊗≫ 𝟙 (𝟙_ C) := by
        rw [← s1]; monoidal
      _ = _ := by rw [← whisker_exchange]; monoidal
  unfold adj ptr ringAt
  rw [show mono (Y ⊗ Y') I = 𝟙 _ ⊗≫ Y ◁ (β_ Y' I).hom ⊗≫ mono Y I ▷ Y' ⊗≫ Y ◁ (β_ I Y').hom ⊗≫ 𝟙 _ by
    unfold mono; rw [BraidedCategory.braiding_tensor_left_hom, BraidedCategory.braiding_tensor_right_hom]; monoidal]
  symm
  calc _ = 𝟙 _ ⊗≫ X ◁ Y ◁ (Y' ◁ η ⊗≫ (β_ Y' I).hom ▷ I) ⊗≫ X ◁ mono Y I ▷ Y' ▷ I ⊗≫
        ((X ⊗ Y) ◁ ((β_ I Y').hom ▷ I ⊗≫ Y' ◁ ε) ≫ f ▷ _) ⊗≫ X ◁ e ⊗≫ 𝟙 _ := by monoidal
    _ = 𝟙 _ ⊗≫ X ◁ Y ◁ η ▷ Y' ⊗≫ X ◁ ((Y ⊗ I) ◁ (β_ Y' I).inv ≫ mono Y I ▷ (Y' ⊗ I)) ⊗≫
        f ▷ (I ⊗ Y' ⊗ I) ⊗≫ X ◁ Y ◁ ((β_ I Y').hom ▷ I ⊗≫ Y' ◁ ε) ⊗≫ X ◁ e ⊗≫ 𝟙 _ := by
      rw [cup_slide, whisker_exchange]; monoidal
    _ = 𝟙 _ ⊗≫ X ◁ Y ◁ η ▷ Y' ⊗≫ X ◁ mono Y I ▷ (I ⊗ Y') ⊗≫ ((X ⊗ Y) ◁ (I ◁ (β_ Y' I).inv) ≫
        f ▷ (I ⊗ Y' ⊗ I)) ⊗≫ X ◁ Y ◁ ((β_ I Y').hom ▷ I ⊗≫ Y' ◁ ε) ⊗≫ X ◁ e ⊗≫ 𝟙 _ := by
      rw [whisker_exchange]; monoidal
    _ = 𝟙 _ ⊗≫ X ◁ Y ◁ η ▷ Y' ⊗≫ X ◁ mono Y I ▷ (I ⊗ Y') ⊗≫ f ▷ (I ⊗ I ⊗ Y') ⊗≫
        X ◁ (𝟙 (((Y ⊗ I) ⊗ I) ⊗ Y') ⊗≫ Y ◁ I ◁ (β_ Y' I).inv ⊗≫ Y ◁ (β_ I Y').hom ▷ I ⊗≫ (Y ⊗ Y') ◁ ε ⊗≫ e) ⊗≫ 𝟙 _ := by
      rw [whisker_exchange]; monoidal
    _ = _ := by rw [← key]; monoidal

/-- The inverse of `mono_tensor_right`. -/
theorem monoInv_tensor_right (Y Z I : C) : monoInv Y (Z ⊗ I) =
    𝟙 _ ⊗≫ Y ◁ (β_ Z I).hom ⊗≫ monoInv Y I ▷ Z ⊗≫ Y ◁ (β_ Z I).inv ⊗≫ monoInv Y Z ▷ I ⊗≫ 𝟙 _ := by
  have h : mono Y (Z ⊗ I) ≫ (𝟙 _ ⊗≫ Y ◁ (β_ Z I).hom ⊗≫ monoInv Y I ▷ Z ⊗≫ Y ◁ (β_ Z I).inv ⊗≫
      monoInv Y Z ▷ I ⊗≫ 𝟙 (Y ⊗ Z ⊗ I)) = 𝟙 _ := by
    rw [mono_tensor_right]
    calc _ = 𝟙 _ ⊗≫ mono Y Z ▷ I ⊗≫ Y ◁ (β_ Z I).hom ⊗≫ mono Y I ▷ Z ⊗≫ Y ◁ ((β_ Z I).inv ≫ (β_ Z I).hom) ⊗≫
          monoInv Y I ▷ Z ⊗≫ Y ◁ (β_ Z I).inv ⊗≫ monoInv Y Z ▷ I ⊗≫ 𝟙 _ := by monoidal
      _ = 𝟙 _ ⊗≫ mono Y Z ▷ I ⊗≫ Y ◁ (β_ Z I).hom ⊗≫ (mono Y I ≫ monoInv Y I) ▷ Z ⊗≫ Y ◁ (β_ Z I).inv ⊗≫
          monoInv Y Z ▷ I ⊗≫ 𝟙 _ := by rw [Iso.inv_hom_id]; monoidal
      _ = 𝟙 _ ⊗≫ mono Y Z ▷ I ⊗≫ Y ◁ ((β_ Z I).hom ≫ (β_ Z I).inv) ⊗≫ monoInv Y Z ▷ I ⊗≫ 𝟙 _ := by
        rw [mono_inv]; monoidal
      _ = 𝟙 _ ⊗≫ (mono Y Z ≫ monoInv Y Z) ▷ I ⊗≫ 𝟙 _ := by rw [Iso.hom_inv_id]; monoidal
      _ = _ := by rw [mono_inv]; monoidal
  calc _ = monoInv Y (Z ⊗ I) ≫ (mono Y (Z ⊗ I) ≫ _) := by rw [h, Category.comp_id]
    _ = _ := by rw [inv_mono_assoc]

/-- `f` on `X ⊗ Y`, conjugated by the double crossing of `Y` with `Z`. -/
def conj {X Y : C} (Z : C) (f : X ⊗ Y ⟶ X ⊗ Y) : (X ⊗ Y) ⊗ Z ⟶ (X ⊗ Y) ⊗ Z :=
  𝟙 _ ⊗≫ X ◁ mono Y Z ⊗≫ f ▷ Z ⊗≫ X ◁ monoInv Y Z ⊗≫ 𝟙 _

theorem conj_tensor {X Y : C} (Z : C) (f : X ⊗ Y ⟶ X ⊗ Y) :
    ptr η ε ((α_ (X ⊗ Y) Z I).hom ≫ conj (Z ⊗ I) f ≫ (α_ (X ⊗ Y) Z I).inv) = conj Z (adj η ε f) := by
  have e : (α_ (X ⊗ Y) Z I).hom ≫ conj (Z ⊗ I) f ≫ (α_ (X ⊗ Y) Z I).inv =
      (𝟙 ((X ⊗ Y) ⊗ Z) ⊗≫ X ◁ mono Y Z ⊗≫ 𝟙 ((X ⊗ Y) ⊗ Z)) ▷ I ≫ ((α_ (X ⊗ Y) Z I).hom ≫ (X ⊗ Y) ◁ (β_ Z I).hom ≫ (α_ (X ⊗ Y) I Z).inv ≫
        (𝟙 ((X ⊗ Y) ⊗ I) ⊗≫ X ◁ mono Y I ⊗≫ f ▷ I ⊗≫ X ◁ monoInv Y I ⊗≫ 𝟙 ((X ⊗ Y) ⊗ I)) ▷ Z ≫ (α_ (X ⊗ Y) I Z).hom ≫
          (X ⊗ Y) ◁ (β_ Z I).inv ≫ (α_ (X ⊗ Y) Z I).inv) ≫
        (𝟙 ((X ⊗ Y) ⊗ Z) ⊗≫ X ◁ monoInv Y Z ⊗≫ 𝟙 ((X ⊗ Y) ⊗ Z)) ▷ I := by
    unfold conj
    rw [mono_tensor_right, monoInv_tensor_right]
    calc _ = 𝟙 _ ⊗≫ X ◁ mono Y Z ▷ I ⊗≫ X ◁ Y ◁ (β_ Z I).hom ⊗≫ X ◁ mono Y I ▷ Z ⊗≫
          ((X ⊗ Y) ◁ (β_ Z I).inv ≫ f ▷ (Z ⊗ I)) ⊗≫ X ◁ Y ◁ (β_ Z I).hom ⊗≫ X ◁ monoInv Y I ▷ Z ⊗≫
          X ◁ Y ◁ (β_ Z I).inv ⊗≫ X ◁ monoInv Y Z ▷ I ⊗≫ 𝟙 _ := by monoidal
      _ = 𝟙 _ ⊗≫ X ◁ mono Y Z ▷ I ⊗≫ X ◁ Y ◁ (β_ Z I).hom ⊗≫ X ◁ mono Y I ▷ Z ⊗≫ f ▷ (I ⊗ Z) ⊗≫
          X ◁ Y ◁ ((β_ Z I).inv ≫ (β_ Z I).hom) ⊗≫ X ◁ monoInv Y I ▷ Z ⊗≫
          X ◁ Y ◁ (β_ Z I).inv ⊗≫ X ◁ monoInv Y Z ▷ I ⊗≫ 𝟙 _ := by rw [whisker_exchange]; monoidal
      _ = _ := by rw [Iso.inv_hom_id]; monoidal
  rw [e, ptr_comp_left, ptr_comp_right, ptr_slide]
  unfold conj adj; monoidal

omit [BraidedCategory C] in
/-- Bending down is injective when the cap has a zigzag partner. -/
theorem bend_injective {X Y Y' : C} [ExactPairing Y' Y] {f g : X ⊗ Y ⟶ X ⊗ Y}
    (h : f ▷ Y' ⊗≫ X ◁ ε_ Y' Y ⊗≫ 𝟙 X = g ▷ Y' ⊗≫ X ◁ ε_ Y' Y ⊗≫ 𝟙 X) : f = g := by
  have key : ∀ k : X ⊗ Y ⟶ X ⊗ Y,
      𝟙 _ ⊗≫ (X ⊗ Y) ◁ η_ Y' Y ⊗≫ (k ▷ Y' ⊗≫ X ◁ ε_ Y' Y ⊗≫ 𝟙 X) ▷ Y ⊗≫ 𝟙 _ = k := by
    intro k
    calc _ = 𝟙 _ ⊗≫ ((X ⊗ Y) ◁ η_ Y' Y ≫ k ▷ (Y' ⊗ Y)) ⊗≫ X ◁ ε_ Y' Y ▷ Y ⊗≫ 𝟙 _ := by monoidal
      _ = k ⊗≫ X ◁ (Y ◁ η_ Y' Y ≫ (α_ Y Y' Y).inv ≫ ε_ Y' Y ▷ Y) ⊗≫ 𝟙 _ := by rw [whisker_exchange]; monoidal
      _ = _ := by rw [ExactPairing.coevaluation_evaluation]; monoidal
  rw [← key f, h, key]

/-! ## Polynomials in an operator that bends to a ring -/

section Linear

open Polynomial

omit [BraidedCategory C]

variable {K : Type*} [CommRing K] [Preadditive C] [Linear K C] [MonoidalPreadditive C] [MonoidalLinear K C]

/-- `f` with its second factor bent down by the cap `e`. -/
def bend {X Y Y' : C} (e : Y ⊗ Y' ⟶ 𝟙_ C) (f : X ⊗ Y ⟶ X ⊗ Y) : (X ⊗ Y) ⊗ Y' ⟶ X :=
  f ▷ Y' ⊗≫ X ◁ e ⊗≫ 𝟙 X

/-- An endomorphism of `Y ⊗ Y'` acting on the last two factors. -/
def act {X Y Y' : C} (r : Y ⊗ Y' ⟶ Y ⊗ Y') : (X ⊗ Y) ⊗ Y' ⟶ (X ⊗ Y) ⊗ Y' :=
  (α_ X Y Y').hom ≫ X ◁ r ≫ (α_ X Y Y').inv

omit [Preadditive C] [MonoidalPreadditive C] in
theorem act_comp {X Y Y' : C} (r s : Y ⊗ Y' ⟶ Y ⊗ Y') : act (X := X) (r ≫ s) = act r ≫ act s := by simp [act]

/-- If `T` bends to `r`, every polynomial in `T` bends to the same polynomial in `r`. -/
theorem aeval_bend {X Y Y' : C} (e : Y ⊗ Y' ⟶ 𝟙_ C) (T : Module.End K (X ⊗ Y ⟶ X ⊗ Y)) (r : End (Y ⊗ Y'))
    (h : ∀ f, bend e (T f) = act r.asHom ≫ bend e f) (p : K[X]) (f : X ⊗ Y ⟶ X ⊗ Y) :
    bend e (aeval T p f) = act (aeval r p : End (Y ⊗ Y')).asHom ≫ bend e f := by
  induction p using Polynomial.induction_on' with
  | add p q hp hq =>
    have e1 : act (X := X) (aeval r (p + q) : End (Y ⊗ Y')).asHom =
        act (aeval r p : End (Y ⊗ Y')).asHom + act (aeval r q : End (Y ⊗ Y')).asHom := by
      rw [map_add]; unfold act
      rw [show ((aeval r p : End (Y ⊗ Y')) + (aeval r q : End (Y ⊗ Y'))).asHom =
          (aeval r p : End (Y ⊗ Y')).asHom + (aeval r q : End (Y ⊗ Y')).asHom from rfl,
        MonoidalPreadditive.whiskerLeft_add, Preadditive.add_comp, Preadditive.comp_add]
    rw [e1, Preadditive.add_comp, ← hp, ← hq, map_add, LinearMap.add_apply]
    simp only [bend, monoidalComp, MonoidalPreadditive.add_whiskerRight, Preadditive.add_comp]
  | monomial k c =>
    have hk : ∀ f, bend e ((T ^ k) f) = act (r ^ k : End (Y ⊗ Y')).asHom ≫ bend e f := by
      induction k with
      | zero => intro f; rw [pow_zero, pow_zero, Module.End.one_apply, End.one_asHom]; simp [act]
      | succ k ih =>
        intro f
        rw [pow_succ, Module.End.mul_apply, ih, h, pow_succ', End.mul_asHom, act_comp, Category.assoc]
    rw [← C_mul_X_pow_eq_monomial, ← smul_eq_C_mul, map_smul, map_smul, map_pow, map_pow, aeval_X, aeval_X,
      LinearMap.smul_apply]
    have e1 : act (X := X) (c • r ^ k : End (Y ⊗ Y')).asHom = c • act (r ^ k : End (Y ⊗ Y')).asHom := by
      unfold act
      rw [End.smul_asHom, MonoidalLinear.whiskerLeft_smul, Linear.smul_comp,
        Linear.comp_smul]
    rw [e1, Linear.smul_comp, ← hk]
    simp only [bend, monoidalComp, MonoidalLinear.smul_whiskerRight, Linear.smul_comp]

end Linear

/-- `adj` bends to the ring. -/
theorem bend_adj {X Y Y' : C} (f : X ⊗ Y ⟶ X ⊗ Y) (e : Y ⊗ Y' ⟶ 𝟙_ C) :
    bend e (adj η ε f) = act (ringAt η ε (Y ⊗ Y')) ≫ bend e f := by
  calc _ = (adj η ε f ▷ Y' ⊗≫ X ◁ e) ⊗≫ 𝟙 X := by unfold bend; monoidal
    _ = _ := by rw [adj_bend]; unfold act bend; monoidal

end QOU.HeckeTemperleyLieb.RingAround
