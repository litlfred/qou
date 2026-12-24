import MathlibExt.RibbonSelfBraiding

/-!
# The left partial trace in a ribbon category

`ptrR` closes the right strand of `f : X ⊗ Y ⟶ X ⊗ Y`. Here `ptrL` closes the left strand of
`f : Y ⊗ X ⟶ Y ⊗ X`, with the coevaluation `𝟙 ⟶ Yᘁ ⊗ Y` that the twist and the braiding give.

* `ptrL_eq_ptrR`: the closed strand can be pulled across the open one, so `ptrL f` is the right
  partial trace of `f` conjugated by the braiding;
* `ptrR_whiskerRight`: morphisms of the open strand leave the partial trace.

Reference: N. Geer, B. Patureau-Mirand, V. Turaev, *Modified quantum dimensions and re-normalized link
invariants*, Compos. Math. 145 (2009) (arXiv:0711.4229).
-/

set_option autoImplicit false

namespace MathlibExt

open CategoryTheory MonoidalCategory BraidedCategory BalancedCategory

namespace RibbonTrace

variable {C : Type*} [Category C] [MonoidalCategory C] [BraidedCategory C] [RightRigidCategory C]
  [RibbonCategory C]

/-- The cup that opens a strand on the left: `𝟙 ⟶ Yᘁ ⊗ Y`. -/
noncomputable def lcup (Y : C) : 𝟙_ C ⟶ Yᘁ ⊗ Y := η_ Y Yᘁ ≫ twist Y ▷ Yᘁ ≫ (β_ Y Yᘁ).hom

/-- **The left partial trace** of `f : Y ⊗ X ⟶ Y ⊗ X`: close the strand `Y` on the left. -/
noncomputable def ptrL {X Y : C} (f : Y ⊗ X ⟶ Y ⊗ X) : X ⟶ X :=
  𝟙 X ⊗≫ lcup Y ▷ X ⊗≫ Yᘁ ◁ f ⊗≫ ε_ Y Yᘁ ▷ X ⊗≫ 𝟙 X

/-- The twist may be applied before `f`. -/
theorem ptrR_twist_first {X Y : C} (f : X ⊗ Y ⟶ X ⊗ Y) :
    ptrR f = 𝟙 X ⊗≫ X ◁ η_ Y Yᘁ ⊗≫ (X ◁ twist Y ≫ f) ▷ Yᘁ ⊗≫ X ◁ rcap Y ⊗≫ 𝟙 X := by
  have h := ptrR_comp_comm (X ◁ twist Y ≫ f) (inv (twist Y))
  have h2 : X ◁ inv (twist Y) ≫ X ◁ twist Y ≫ f = f := by
    rw [← MonoidalCategory.whiskerLeft_comp_assoc]; simp
  rw [h2] at h
  rw [← h, ptrR]
  simp only [Category.assoc, ← MonoidalCategory.whiskerLeft_comp, IsIso.inv_hom_id,
    whiskerLeft_id, Category.comp_id]

/-- **The left partial trace is the right one after a crossing.** -/
theorem ptrL_eq_ptrR {X Y : C} (f : Y ⊗ X ⟶ Y ⊗ X) :
    ptrL f = ptrR ((β_ X Y).hom ≫ f ≫ (β_ X Y).inv) := by
  have hcap : (β_ X Y).inv ▷ Yᘁ ≫ (α_ _ _ _).hom ≫ X ◁ rcap Y ≫ (ρ_ X).hom =
      (α_ _ _ _).hom ≫ Y ◁ (β_ X Yᘁ).hom ≫ (α_ _ _ _).inv ≫ rcap Y ▷ X ≫ (λ_ X).hom := by
    have h := braiding_naturality_right X (rcap Y)
    rw [braiding_tensorUnit_right, braiding_tensor_right_hom] at h
    simp only [Category.assoc] at h
    have h2 := (cancel_mono (λ_ X).hom).2 h
    simp only [Category.assoc, Iso.inv_hom_id, Category.comp_id] at h2
    rw [h2, Iso.hom_inv_id_assoc, ← comp_whiskerRight_assoc, Iso.inv_hom_id, id_whiskerRight,
      Category.id_comp]
  have hcup : X ◁ η_ Y Yᘁ ≫ (α_ _ _ _).inv ≫ (β_ X Y).hom ▷ Yᘁ ≫ (α_ _ _ _).hom ≫
      Y ◁ (β_ X Yᘁ).hom ≫ (α_ _ _ _).inv = (ρ_ X).hom ≫ (λ_ X).inv ≫ η_ Y Yᘁ ▷ X := by
    have h := braiding_naturality_right X (η_ Y Yᘁ)
    rw [braiding_tensorUnit_right, braiding_tensor_right_hom] at h
    simpa only [Category.assoc] using h
  symm
  calc _ = 𝟙 X ⊗≫ X ◁ η_ Y Yᘁ ⊗≫ (X ◁ twist Y ≫ (β_ X Y).hom ≫ f) ▷ Yᘁ ⊗≫
          ((β_ X Y).inv ▷ Yᘁ ≫ (α_ _ _ _).hom ≫ X ◁ rcap Y ≫ (ρ_ X).hom) := by
        rw [ptrR_twist_first]; monoidal
    _ = 𝟙 X ⊗≫ X ◁ η_ Y Yᘁ ⊗≫ ((β_ X Y).hom ≫ twist Y ▷ X ≫ f) ▷ Yᘁ ⊗≫
          Y ◁ (β_ X Yᘁ).hom ⊗≫ (β_ Y Yᘁ).hom ▷ X ⊗≫ ε_ Y Yᘁ ▷ X ⊗≫ 𝟙 X := by
        rw [hcap, braiding_naturality_right_assoc, rcap]; monoidal
    _ = 𝟙 X ⊗≫ X ◁ η_ Y Yᘁ ⊗≫ (β_ X Y).hom ▷ Yᘁ ⊗≫
          ((twist Y ▷ X ≫ f) ▷ Yᘁ ≫ (β_ (Y ⊗ X) Yᘁ).hom) ⊗≫ ε_ Y Yᘁ ▷ X ⊗≫ 𝟙 X := by
        rw [braiding_tensor_left_hom]; monoidal
    _ = 𝟙 X ⊗≫ (X ◁ η_ Y Yᘁ ≫ (α_ _ _ _).inv ≫ (β_ X Y).hom ▷ Yᘁ ≫ (α_ _ _ _).hom ≫
          Y ◁ (β_ X Yᘁ).hom ≫ (α_ _ _ _).inv) ⊗≫ ((β_ Y Yᘁ).hom ≫ Yᘁ ◁ twist Y) ▷ X ⊗≫
          Yᘁ ◁ f ⊗≫ ε_ Y Yᘁ ▷ X ⊗≫ 𝟙 X := by
        rw [braiding_naturality_left, braiding_tensor_left_hom]; monoidal
    _ = _ := by
        rw [hcup, ← braiding_naturality_left, ptrL, lcup]; monoidal

/-- Morphisms of the open strand leave the right partial trace on both sides. -/
theorem ptrR_whiskerRight {X X' Y : C} (a : X ⟶ X') (g : X' ⊗ Y ⟶ X' ⊗ Y) (b : X' ⟶ X) :
    ptrR (a ▷ Y ≫ g ≫ b ▷ Y) = a ≫ ptrR g ≫ b := by
  calc _ = 𝟙 X ⊗≫ (X ◁ η_ Y Yᘁ ≫ a ▷ (Y ⊗ Yᘁ)) ⊗≫ (g ≫ (b ▷ Y ≫ X ◁ twist Y)) ▷ Yᘁ ⊗≫
          X ◁ rcap Y ⊗≫ 𝟙 X := by rw [ptrR]; monoidal
    _ = 𝟙 X ⊗≫ (a ▷ 𝟙_ C ≫ X' ◁ η_ Y Yᘁ) ⊗≫ (g ≫ X' ◁ twist Y) ▷ Yᘁ ⊗≫
          (b ▷ (Y ⊗ Yᘁ) ≫ X ◁ rcap Y) ⊗≫ 𝟙 X := by
        rw [whisker_exchange a, ← whisker_exchange b (twist Y)]; monoidal
    _ = _ := by rw [← whisker_exchange b, ptrR]; monoidal

end RibbonTrace
end MathlibExt
