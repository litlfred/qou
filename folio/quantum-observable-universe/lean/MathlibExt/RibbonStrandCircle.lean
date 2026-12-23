/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.RibbonSelfBraiding

set_option autoImplicit false

/-!
# Closed strands around `X` and around `X ⊗ E`

In a ribbon category let `g : Y ⟶ Y`. Closing `Y` after it has passed once around `X` gives an
endomorphism `psi X g` of `X`: the closure of `g` put around the strand `X`. For `X ⊗ E` one may
also let the last strand `E` take part in the braid, `w : E ⊗ Y ⟶ E ⊗ Y`; the result is
`Lam X E w : X ⊗ E ⟶ X ⊗ E`.

* `psi_naturality`: `psi X g` slides along every morphism of `X`, so it is central;
* `psi_tensor`: closures side by side multiply;
* `Lam_whiskerLeft`: if `E` takes no part, `Lam` is `psi (X ⊗ E) g`;
* `Lam_inv_monodromy`: if `E` is first unlinked from `Y`, the closure goes around `X` only;
* `Lam_kink`: if `E` crosses the first closed strand once, the two strands join into one, which
  goes around `X` with one curl;
* `Lam_comm`: `Lam` is cyclic in the part of the braid on the closed strands.

-- Ref: [arxiv-math-0102098v1] Morton, Skein theory and the Murphy operators, §3.2, §4.2
-/

namespace MathlibExt
namespace RibbonTrace

open CategoryTheory MonoidalCategory BraidedCategory BalancedCategory

variable {C : Type*} [Category C] [MonoidalCategory C] [BraidedCategory C] [RightRigidCategory C]
  [RibbonCategory C]

/-- The closure of `g` around the strand `X`: `Y` passes once around `X`, then `g`, then close. -/
noncomputable def psi (X : C) {Y : C} (g : Y ⟶ Y) : X ⟶ X :=
  ptrR (((β_ X Y).hom ≫ (β_ Y X).hom) ≫ X ◁ g)

/-- The closure over `Y` of a braid `w` of `E` and `Y`, where `Y` also passes once around `X ⊗ E`. -/
noncomputable def Lam (X E : C) {Y : C} (w : E ⊗ Y ⟶ E ⊗ Y) : X ⊗ E ⟶ X ⊗ E :=
  ptrR (((α_ X E Y).hom ≫ X ◁ w ≫ (α_ X E Y).inv) ≫ (β_ (X ⊗ E) Y).hom ≫ (β_ Y (X ⊗ E)).hom)

/-- If the strand `E` takes no part in the braid, the closure goes around `X ⊗ E`. -/
theorem Lam_whiskerLeft (X E : C) {Y : C} (g : Y ⟶ Y) : Lam X E (E ◁ g) = psi (X ⊗ E) g := by
  have h : (α_ X E Y).hom ≫ X ◁ (E ◁ g) ≫ (α_ X E Y).inv = (X ⊗ E) ◁ g := by monoidal
  rw [Lam, psi, h, ptrR_comp_comm]

/-- Cyclicity in the closed strands. -/
theorem Lam_comm (X E : C) {Y : C} (w : E ⊗ Y ⟶ E ⊗ Y) (g : Y ⟶ Y) :
    Lam X E (w ≫ E ◁ g) = Lam X E (E ◁ g ≫ w) := by
  have h1 : (α_ X E Y).hom ≫ X ◁ (w ≫ E ◁ g) ≫ (α_ X E Y).inv =
      ((α_ X E Y).hom ≫ X ◁ w ≫ (α_ X E Y).inv) ≫ (X ⊗ E) ◁ g := by monoidal
  have h2 : (α_ X E Y).hom ≫ X ◁ (E ◁ g ≫ w) ≫ (α_ X E Y).inv =
      (X ⊗ E) ◁ g ≫ ((α_ X E Y).hom ≫ X ◁ w ≫ (α_ X E Y).inv) := by monoidal
  rw [Lam, Lam, h1, h2, Category.assoc ((X ⊗ E) ◁ g), ← ptrR_comp_comm]
  congr 1
  simp only [Category.assoc]
  rw [← braiding_naturality_left, ← braiding_naturality_right_assoc]

/-- Closures around a strand slide along every morphism of the strand. -/
theorem psi_naturality {X X' Y : C} (f : X ⟶ X') (g : Y ⟶ Y) :
    psi X g ≫ f = f ≫ psi X' g := by
  refine ptrR_naturality f ?_
  simp only [Category.assoc]
  rw [whisker_exchange, ← braiding_naturality_right_assoc, ← braiding_naturality_left_assoc]

/-- A closed strand that passes `E`, does `f` with `X` and comes back passes `E` for free. -/
theorem ptrR_conj (X E : C) {Y : C} (f : X ⊗ Y ⟶ X ⊗ Y) :
    ptrR ((α_ X E Y).hom ≫ X ◁ (β_ Y E).inv ≫ (α_ X Y E).inv ≫ f ▷ E ≫ (α_ X Y E).hom ≫
      X ◁ (β_ Y E).hom ≫ (α_ X E Y).inv) = ptrR f ▷ E := by
  have hcup : 𝟙 E ⊗≫ E ◁ η_ Y Yᘁ ⊗≫ (β_ Y E).inv ▷ Yᘁ ⊗≫ 𝟙 (Y ⊗ E ⊗ Yᘁ) =
      𝟙 E ⊗≫ η_ Y Yᘁ ▷ E ⊗≫ Y ◁ (β_ Yᘁ E).hom ⊗≫ 𝟙 (Y ⊗ E ⊗ Yᘁ) := by
    have h : η_ Y Yᘁ ▷ E ≫ (β_ (Y ⊗ Yᘁ) E).hom = (λ_ E).hom ≫ (ρ_ E).inv ≫ E ◁ η_ Y Yᘁ := by
      rw [braiding_naturality_left, braiding_tensorUnit_left, Category.assoc]
    rw [braiding_tensor_left_hom] at h
    calc _ = 𝟙 E ⊗≫ ((λ_ E).hom ≫ (ρ_ E).inv ≫ E ◁ η_ Y Yᘁ) ⊗≫ (β_ Y E).inv ▷ Yᘁ ⊗≫
          𝟙 (Y ⊗ E ⊗ Yᘁ) := by monoidal
      _ = 𝟙 E ⊗≫ η_ Y Yᘁ ▷ E ⊗≫ Y ◁ (β_ Yᘁ E).hom ⊗≫ ((β_ Y E).hom ≫ (β_ Y E).inv) ▷ Yᘁ ⊗≫
          𝟙 (Y ⊗ E ⊗ Yᘁ) := by rw [← h]; monoidal
      _ = _ := by rw [Iso.hom_inv_id]; monoidal
  have hcap : 𝟙 (Y ⊗ Yᘁ ⊗ E) ⊗≫ Y ◁ (β_ Yᘁ E).hom ⊗≫ (β_ Y E).hom ▷ Yᘁ ⊗≫ E ◁ rcap Y ⊗≫ 𝟙 E =
      𝟙 (Y ⊗ Yᘁ ⊗ E) ⊗≫ rcap Y ▷ E ⊗≫ 𝟙 E := by
    have h := braiding_naturality_left (rcap Y) E
    rw [braiding_tensor_left_hom, braiding_tensorUnit_left] at h
    calc _ = 𝟙 (Y ⊗ Yᘁ ⊗ E) ⊗≫ (((α_ Y Yᘁ E).hom ≫ Y ◁ (β_ Yᘁ E).hom ≫ (α_ Y E Yᘁ).inv ≫
          (β_ Y E).hom ▷ Yᘁ ≫ (α_ E Y Yᘁ).hom) ≫ E ◁ rcap Y) ⊗≫ 𝟙 E := by monoidal
      _ = _ := by rw [← h]; monoidal
  calc _ = 𝟙 _ ⊗≫ X ◁ (𝟙 E ⊗≫ E ◁ η_ Y Yᘁ ⊗≫ (β_ Y E).inv ▷ Yᘁ ⊗≫ 𝟙 (Y ⊗ E ⊗ Yᘁ)) ⊗≫
          (f ▷ E) ▷ Yᘁ ⊗≫ X ◁ ((β_ Y E).hom ≫ E ◁ twist Y) ▷ Yᘁ ⊗≫ (X ⊗ E) ◁ rcap Y ⊗≫ 𝟙 _ := by
        rw [ptrR]; monoidal
    _ = 𝟙 _ ⊗≫ X ◁ (η_ Y Yᘁ ▷ E) ⊗≫ ((X ⊗ Y) ◁ (β_ Yᘁ E).hom ≫ f ▷ (E ⊗ Yᘁ)) ⊗≫
          X ◁ (twist Y ▷ E ≫ (β_ Y E).hom) ▷ Yᘁ ⊗≫ (X ⊗ E) ◁ rcap Y ⊗≫ 𝟙 _ := by
        rw [hcup, ← braiding_naturality_left]; monoidal
    _ = 𝟙 _ ⊗≫ X ◁ (η_ Y Yᘁ ▷ E) ⊗≫ f ▷ (Yᘁ ⊗ E) ⊗≫ X ◁ (Y ◁ (β_ Yᘁ E).hom ≫
          twist Y ▷ (E ⊗ Yᘁ)) ⊗≫
          X ◁ (β_ Y E).hom ▷ Yᘁ ⊗≫ (X ⊗ E) ◁ rcap Y ⊗≫ 𝟙 _ := by
        rw [whisker_exchange]; monoidal
    _ = 𝟙 _ ⊗≫ X ◁ (η_ Y Yᘁ ▷ E) ⊗≫ f ▷ (Yᘁ ⊗ E) ⊗≫ X ◁ (twist Y ▷ (Yᘁ ⊗ E)) ⊗≫
          X ◁ (𝟙 (Y ⊗ Yᘁ ⊗ E) ⊗≫ Y ◁ (β_ Yᘁ E).hom ⊗≫ (β_ Y E).hom ▷ Yᘁ ⊗≫ E ◁ rcap Y ⊗≫ 𝟙 E)
            ⊗≫ 𝟙 _ := by
        rw [whisker_exchange]; monoidal
    _ = _ := by rw [hcap, ptrR]; monoidal

/-- If `Y` is first unlinked from `E`, the closure goes around `X` only. -/
theorem Lam_inv_monodromy (X E : C) {Y : C} (g : Y ⟶ Y) :
    Lam X E (E ◁ g ≫ (β_ Y E).inv ≫ (β_ E Y).inv) = psi X g ▷ E := by
  have h : E ◁ g ≫ (β_ Y E).inv = (β_ Y E).inv ≫ g ▷ E := by
    rw [braiding_inv_naturality_right]
  rw [psi, ptrR_comp_comm, ← ptrR_conj, Lam]
  congr 1
  rw [braiding_tensor_left_hom, braiding_tensor_right_hom]
  calc _ = 𝟙 _ ⊗≫ X ◁ (E ◁ g ≫ (β_ Y E).inv) ⊗≫ X ◁ ((β_ E Y).inv ≫ (β_ E Y).hom) ⊗≫
        ((β_ X Y).hom ≫ (β_ Y X).hom) ▷ E ⊗≫ X ◁ (β_ Y E).hom ⊗≫ 𝟙 _ := by monoidal
    _ = _ := by rw [h, Iso.inv_hom_id]; monoidal

/-- A strand to the left of a partial trace. -/
theorem ptrR_whiskerLeft (X : C) {A Y : C} (f : A ⊗ Y ⟶ A ⊗ Y) :
    ptrR ((α_ X A Y).hom ≫ X ◁ f ≫ (α_ X A Y).inv) = X ◁ ptrR f := by
  rw [ptrR, ptrR]; monoidal

/-- An endomorphism of the open strand leaves the partial trace on the right. -/
theorem ptrR_comp_whiskerRight {X Y : C} (f : X ⊗ Y ⟶ X ⊗ Y) (g : X ⟶ X) :
    ptrR (f ≫ g ▷ Y) = ptrR f ≫ g := by
  have hθ : (f ≫ g ▷ Y) ≫ X ◁ twist Y = (f ≫ X ◁ twist Y) ≫ g ▷ Y := by
    rw [Category.assoc, Category.assoc, whisker_exchange]
  calc _ = 𝟙 X ⊗≫ X ◁ η_ Y Yᘁ ⊗≫ (f ≫ X ◁ twist Y) ▷ Yᘁ ⊗≫
        (g ▷ (Y ⊗ Yᘁ) ≫ X ◁ rcap Y) ⊗≫ 𝟙 X := by rw [ptrR, hθ]; monoidal
    _ = _ := by rw [← whisker_exchange, ptrR]; monoidal

/-- Morphisms of the open strand leave the partial trace on both sides. -/
theorem ptrR_sandwich {X X' Y : C} (g : X ≅ X') (f : X' ⊗ Y ⟶ X' ⊗ Y) (k : X' ⟶ X) :
    ptrR (g.hom ▷ Y ≫ f ≫ k ▷ Y) = g.hom ≫ ptrR f ≫ k := by
  have := ptrR_naturality g.hom (f := g.hom ▷ Y ≫ f ≫ k ▷ Y) (f' := f ≫ (k ≫ g.hom) ▷ Y)
    (by simp)
  rw [ptrR_comp_whiskerRight] at this
  rw [← cancel_mono g.hom, this]; simp

/-- **Closing a kink.** If `E` crosses the first closed strand once, the two become one strand, which
passes around `X` with one curl. -/
theorem Lam_kink (X E : C) {Y : C} (w : E ⊗ Y ⟶ E ⊗ Y) :
    Lam X E (Y := E ⊗ Y) (E ◁ w ≫ (α_ E E Y).inv ≫ (β_ E E).inv ▷ Y ≫ (α_ E E Y).hom) =
      ((β_ X E).hom ≫ (β_ E X).hom) ≫ X ◁ twist E ≫ Lam X E w := by
  have h1 : (α_ (X ⊗ E) E Y).hom ≫ (((α_ X E (E ⊗ Y)).hom ≫ X ◁ (E ◁ w ≫ (α_ E E Y).inv ≫
      (β_ E E).inv ▷ Y ≫ (α_ E E Y).hom) ≫ (α_ X E (E ⊗ Y)).inv) ≫
      (β_ (X ⊗ E) (E ⊗ Y)).hom ≫ (β_ (E ⊗ Y) (X ⊗ E)).hom) ≫ (α_ (X ⊗ E) E Y).inv =
      (((β_ X E).hom ▷ E ≫ (α_ E X E).hom) ▷ Y) ≫
        ((α_ E (X ⊗ E) Y).hom ≫ E ◁ (((α_ X E Y).hom ≫ X ◁ w ≫ (α_ X E Y).inv) ≫
          (β_ (X ⊗ E) Y).hom ≫ (β_ Y (X ⊗ E)).hom) ≫ (α_ E (X ⊗ E) Y).inv) ≫
        (((α_ E X E).inv ≫ (β_ E X).hom ▷ E ≫ (α_ X E E).hom ≫ X ◁ (β_ E E).hom ≫
          (α_ X E E).inv) ▷ Y) := by
    simp only [braiding_tensor_left_hom, braiding_tensor_right_hom]
    calc _ = 𝟙 _ ⊗≫ X ◁ E ◁ w ⊗≫ X ◁ ((β_ E E).inv ≫ (β_ E E).hom) ▷ Y ⊗≫
          (β_ X E).hom ▷ (E ⊗ Y) ⊗≫ E ◁ X ◁ (β_ E Y).hom ⊗≫
          E ◁ ((β_ X Y).hom ≫ (β_ Y X).hom) ▷ E ⊗≫ ((β_ E X).hom ▷ (Y ⊗ E) ≫
          (X ⊗ E) ◁ (β_ Y E).hom) ⊗≫ X ◁ (β_ E E).hom ▷ Y ⊗≫ 𝟙 _ := by monoidal
      _ = 𝟙 _ ⊗≫ ((X ⊗ E) ◁ w ≫ (β_ X E).hom ▷ (E ⊗ Y)) ⊗≫ E ◁ X ◁ (β_ E Y).hom ⊗≫
          E ◁ ((β_ X Y).hom ≫ (β_ Y X).hom) ▷ E ⊗≫ ((β_ E X).hom ▷ (Y ⊗ E) ≫
          (X ⊗ E) ◁ (β_ Y E).hom) ⊗≫ X ◁ (β_ E E).hom ▷ Y ⊗≫ 𝟙 _ := by
        rw [Iso.inv_hom_id]; monoidal
      _ = 𝟙 _ ⊗≫ ((β_ X E).hom ▷ (E ⊗ Y) ≫ (E ⊗ X) ◁ w) ⊗≫ E ◁ X ◁ (β_ E Y).hom ⊗≫
          E ◁ ((β_ X Y).hom ≫ (β_ Y X).hom) ▷ E ⊗≫ ((E ⊗ X) ◁ (β_ Y E).hom ≫
          (β_ E X).hom ▷ (E ⊗ Y)) ⊗≫ X ◁ (β_ E E).hom ▷ Y ⊗≫ 𝟙 _ := by
        rw [whisker_exchange (β_ X E).hom, whisker_exchange (β_ E X).hom]
      _ = _ := by monoidal
  have h2 : ((β_ X E).hom ▷ E ≫ (α_ E X E).hom) ≫ E ◁ Lam X E w ≫
      ((α_ E X E).inv ≫ (β_ E X).hom ▷ E ≫ (α_ X E E).hom ≫ X ◁ (β_ E E).hom ≫
          (α_ X E E).inv) = ((β_ X E).hom ≫ (β_ E X).hom) ▷ E ≫
      ((α_ X E E).hom ≫ X ◁ (β_ E E).hom ≫ (α_ X E E).inv) ≫ Lam X E w ▷ E := by
    have h := braiding_naturality_right E (Lam X E w)
    rw [braiding_tensor_right_hom] at h
    calc _ = 𝟙 _ ⊗≫ (β_ X E).hom ▷ E ⊗≫ (E ◁ Lam X E w ≫ (α_ E X E).inv ≫ (β_ E X).hom ▷ E ≫
          (α_ X E E).hom ≫ X ◁ (β_ E E).hom ≫ (α_ X E E).inv) ⊗≫ 𝟙 _ := by monoidal
      _ = _ := by rw [h]; monoidal
  rw [Lam, ptrR_tensor, h1]
  have h3 := ptrR_sandwich (Y := Y) (whiskerRightIso (β_ X E) E ≪≫ α_ E X E)
    ((α_ E (X ⊗ E) Y).hom ≫ E ◁ (((α_ X E Y).hom ≫ X ◁ w ≫ (α_ X E Y).inv) ≫
          (β_ (X ⊗ E) Y).hom ≫ (β_ Y (X ⊗ E)).hom) ≫ (α_ E (X ⊗ E) Y).inv)
    ((α_ E X E).inv ≫ (β_ E X).hom ▷ E ≫ (α_ X E E).hom ≫ X ◁ (β_ E E).hom ≫ (α_ X E E).inv)
  simp only [Iso.trans_hom, whiskerRightIso_hom] at h3
  rw [h3, ptrR_whiskerLeft]
  change ptrR (((β_ X E).hom ▷ E ≫ (α_ E X E).hom) ≫ E ◁ Lam X E w ≫ _) = _
  rw [h2, ptrR_whiskerRight_comp, ptrR_comp_whiskerRight, ptrR_whiskerLeft, ptrR_braiding]

/-- Cyclicity of the closure. -/
theorem psi_trace (X : C) {Y Z : C} (a : Y ⟶ Z) (b : Z ⟶ Y) : psi X (a ≫ b) = psi X (b ≫ a) := by
  rw [psi, psi, MonoidalCategory.whiskerLeft_comp, MonoidalCategory.whiskerLeft_comp,
    ← Category.assoc, ptrR_comp_comm]
  congr 1
  simp only [Category.assoc]
  rw [braiding_naturality_right_assoc, braiding_naturality_left_assoc]

/-- A closed diagram beside `X ⊗ E` is a closed diagram beside `X`. -/
theorem beside_whiskerLeft (X E : C) {Y : C} (g : Y ⟶ Y) :
    ptrR ((X ⊗ E) ◁ g) = ptrR (X ◁ g) ▷ E := by
  rw [← ptrR_conj]
  have h : E ◁ g = (β_ Y E).inv ≫ g ▷ E ≫ (β_ Y E).hom := by
    rw [braiding_naturality_left, Iso.inv_hom_id_assoc]
  congr 1
  calc (X ⊗ E) ◁ g = (α_ X E Y).hom ≫ X ◁ (E ◁ g) ≫ (α_ X E Y).inv := by monoidal
    _ = _ := by
        rw [h, MonoidalCategory.whiskerLeft_comp, MonoidalCategory.whiskerLeft_comp]
        monoidal

/-- Closed diagrams beside `X` multiply. -/
theorem beside_tensor (X : C) {Y Z : C} (f : Y ⟶ Y) (g : Z ⟶ Z) :
    ptrR (X ◁ (f ⊗ₘ g)) = ptrR (X ◁ g) ≫ ptrR (X ◁ f) := by
  have h : (α_ X Y Z).hom ≫ X ◁ (f ⊗ₘ g) ≫ (α_ X Y Z).inv = (X ⊗ Y) ◁ g ≫ (X ◁ f) ▷ Z := by
    rw [tensorHom_def']; monoidal
  rw [ptrR_tensor, h, ptrR_comp_whiskerRight, beside_whiskerLeft, ptrR_whiskerRight_comp]

/-- **Closures side by side around `X` multiply.** -/
theorem psi_tensor (X : C) {Y Z : C} (f : Y ⟶ Y) (g : Z ⟶ Z) :
    psi X (f ⊗ₘ g) = psi X g ≫ psi X f := by
  have h : (α_ X Y Z).hom ≫ (((β_ X (Y ⊗ Z)).hom ≫ (β_ (Y ⊗ Z) X).hom) ≫ X ◁ (f ⊗ₘ g)) ≫
      (α_ X Y Z).inv = (β_ X Y).hom ▷ Z ≫
        ((α_ Y X Z).hom ≫ Y ◁ (((β_ X Z).hom ≫ (β_ Z X).hom) ≫ X ◁ g) ≫ (α_ Y X Z).inv) ≫
        ((β_ Y X).hom ≫ X ◁ f) ▷ Z := by
    rw [braiding_tensor_right_hom, braiding_tensor_left_hom, tensorHom_def']
    calc _ = 𝟙 _ ⊗≫ (β_ X Y).hom ▷ Z ⊗≫ Y ◁ ((β_ X Z).hom ≫ (β_ Z X).hom) ⊗≫
          ((β_ Y X).hom ▷ Z ≫ (X ⊗ Y) ◁ g) ⊗≫ X ◁ f ▷ Z ⊗≫ 𝟙 _ := by monoidal
      _ = _ := by rw [← whisker_exchange]; monoidal
  have h2 := ptrR_sandwich (Y := Z) (β_ X Y)
    ((α_ Y X Z).hom ≫ Y ◁ (((β_ X Z).hom ≫ (β_ Z X).hom) ≫ X ◁ g) ≫ (α_ Y X Z).inv)
    ((β_ Y X).hom ≫ X ◁ f)
  rw [psi, ptrR_tensor, h, h2, ptrR_whiskerLeft]
  change ptrR ((β_ X Y).hom ≫ Y ◁ psi X g ≫ (β_ Y X).hom ≫ X ◁ f) = _
  rw [← braiding_naturality_left_assoc, ptrR_whiskerRight_comp]
  simp only [psi, Category.assoc]

end RibbonTrace
end MathlibExt
