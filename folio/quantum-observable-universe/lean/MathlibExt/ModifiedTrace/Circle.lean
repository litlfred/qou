import Mathlib.CategoryTheory.Monoidal.Rigid.Braided
import MathlibExt.ModifiedTrace.Ambidextrous

/-!
# A circle around a strand factors through the colour of the circle

The open Hopf link `openHopf V J` is a circle coloured `J` around a strand coloured `V`. Cut the
circle where it passes in front of the strand: the link becomes a composite
`V ⟶ J ⊗ (V ⊗ Jᘁ) ⟶ V` (`loopIn_loopOut`). The composite in the other order, closed over
`V ⊗ Jᘁ`, is a circle coloured `V` around `J` (`ptrR_loopOut_loopIn`).
-/

set_option autoImplicit false

namespace MathlibExt

open CategoryTheory MonoidalCategory BraidedCategory BalancedCategory

namespace RibbonTrace

variable {C : Type*} [Category C] [MonoidalCategory C] [BraidedCategory C] [RightRigidCategory C]
  [RibbonCategory C]

/-- A strand beside the partial trace leaves it. -/
theorem ptrR_whiskerLeft {W X Y : C} (g : X ⊗ Y ⟶ X ⊗ Y) :
    ptrR ((α_ W X Y).hom ≫ W ◁ g ≫ (α_ W X Y).inv) = W ◁ ptrR g := by
  rw [ptrR, ptrR]; monoidal

/-- The cap that closes a strand on the right, with the twist: `Y ⊗ Yᘁ ⟶ 𝟙`. -/
noncomputable def tcap (Y : C) : Y ⊗ Yᘁ ⟶ 𝟙_ C := twist Y ▷ Yᘁ ≫ rcap Y

/-- The twist of `Yᘁ` followed by a full turn and the cap is the inverse twist of `Y`. -/
theorem twist_monodromy_evaluation (Y : C) :
    twist Yᘁ ▷ Y ≫ (β_ Yᘁ Y).hom ≫ (β_ Y Yᘁ).hom ≫ ε_ Y Yᘁ = Yᘁ ◁ inv (twist Y) ≫ ε_ Y Yᘁ := by
  have h := twist_naturality (ε_ Y Yᘁ)
  have h2 : (Yᘁ ◁ twist Y ≫ twist Yᘁ ▷ Y) ≫ (β_ Yᘁ Y).hom ≫ (β_ Y Yᘁ).hom ≫ ε_ Y Yᘁ =
      ε_ Y Yᘁ := by
    rw [twist_unit, Category.comp_id, twist_tensor] at h
    simp only [Category.assoc] at h
    have h3 := congrArg (· ≫ ε_ Y Yᘁ) (tensorHom_comp_monodromy (twist Yᘁ) (twist Y))
    simp only [Category.assoc] at h3
    rw [← tensorHom_def', h3, h]
  rw [Category.assoc] at h2
  rw [← cancel_epi (Yᘁ ◁ twist Y), h2, ← MonoidalCategory.whiskerLeft_comp_assoc,
    IsIso.hom_inv_id, whiskerLeft_id, Category.id_comp]

/-- **Straightening**: capping `Y ⊗ Yᘁ`, opening it again and closing `Yᘁ` leaves `Y` alone. -/
theorem ptrR_tcap_coevaluation (Y : C) : ptrR (tcap Y ≫ η_ Y Yᘁ) = 𝟙 Y := by
  letI := BraidedCategory.exactPairing_swap Y Yᘁ
  rw [ptrR_eq_pairing (Y := Yᘁ) Y]
  have zig : Y ◁ (η_ Y Yᘁ ≫ (β_ Yᘁ Y).inv) ≫ (α_ _ _ _).inv ≫
      ((β_ Y Yᘁ).hom ≫ ε_ Y Yᘁ) ▷ Y = (ρ_ Y).hom ≫ (λ_ Y).inv :=
    ExactPairing.coevaluation_evaluation Yᘁ Y
  have zag := ExactPairing.evaluation_coevaluation Y Yᘁ
  change 𝟙 Y ⊗≫ Y ◁ (η_ Y Yᘁ ≫ (β_ Yᘁ Y).inv) ⊗≫ ((tcap Y ≫ η_ Y Yᘁ) ≫ Y ◁ twist Yᘁ) ▷ Y ⊗≫
    Y ◁ ((β_ Yᘁ Y).hom ≫ (β_ Y Yᘁ).hom ≫ ε_ Y Yᘁ) ⊗≫ 𝟙 Y = _
  calc _ = 𝟙 Y ⊗≫ (Y ◁ (η_ Y Yᘁ ≫ (β_ Yᘁ Y).inv) ≫ twist Y ▷ (Yᘁ ⊗ Y)) ⊗≫
          ((β_ Y Yᘁ).hom ≫ ε_ Y Yᘁ) ▷ Y ⊗≫ η_ Y Yᘁ ▷ Y ⊗≫
          Y ◁ (twist Yᘁ ▷ Y ≫ (β_ Yᘁ Y).hom ≫ (β_ Y Yᘁ).hom ≫ ε_ Y Yᘁ) ⊗≫ 𝟙 Y := by
        rw [tcap, rcap]; monoidal
    _ = twist Y ≫ (𝟙 Y ⊗≫ (Y ◁ (η_ Y Yᘁ ≫ (β_ Yᘁ Y).inv) ≫ (α_ _ _ _).inv ≫
          ((β_ Y Yᘁ).hom ≫ ε_ Y Yᘁ) ▷ Y) ⊗≫ (η_ Y Yᘁ ▷ Y ≫
          (Y ⊗ Yᘁ) ◁ inv (twist Y)) ⊗≫ Y ◁ ε_ Y Yᘁ ⊗≫ 𝟙 Y) := by
        rw [twist_monodromy_evaluation, whisker_exchange]; monoidal
    _ = twist Y ≫ inv (twist Y) ≫ (𝟙 Y ⊗≫ (η_ Y Yᘁ ▷ Y ≫ (α_ _ _ _).hom ≫ Y ◁ ε_ Y Yᘁ) ⊗≫ 𝟙 Y) := by
        rw [zig, ← whisker_exchange]; monoidal
    _ = _ := by rw [zag]; simp [monoidalComp]

/-- Strand `J` pulled across `V`, and the way back closed up: `V ⟶ J ⊗ (V ⊗ Jᘁ)`. -/
noncomputable def loopIn (J V : C) : V ⟶ J ⊗ (V ⊗ Jᘁ) :=
  𝟙 V ⊗≫ V ◁ η_ J Jᘁ ⊗≫ (β_ V J).hom ▷ Jᘁ ⊗≫ 𝟙 _

/-- The way back: close the strand `Jᘁ` after `J` has crossed `V`: `J ⊗ (V ⊗ Jᘁ) ⟶ V`. -/
noncomputable def loopOut (J V : C) : J ⊗ (V ⊗ Jᘁ) ⟶ V :=
  𝟙 _ ⊗≫ (β_ J V).hom ▷ Jᘁ ⊗≫ V ◁ tcap J ⊗≫ 𝟙 V

/-- Going in and out is a circle coloured `J` around `V`. -/
theorem loopIn_loopOut (J V : C) : loopIn J V ≫ loopOut J V = openHopf V J := by
  rw [loopIn, loopOut, openHopf, ptrR, tcap]; monoidal

/-- Going out and in, closed over `V ⊗ Jᘁ`, is a circle coloured `V` around `J`. -/
theorem ptrR_loopOut_loopIn (J V : C) : ptrR (loopOut J V ≫ loopIn J V) = openHopf J V := by
  have h : (α_ J V Jᘁ).hom ≫ (loopOut J V ≫ loopIn J V) ≫ (α_ J V Jᘁ).inv =
      (β_ J V).hom ▷ Jᘁ ≫ ((α_ V J Jᘁ).hom ≫ V ◁ (tcap J ≫ η_ J Jᘁ) ≫ (α_ V J Jᘁ).inv) ≫
        (β_ V J).hom ▷ Jᘁ := by
    rw [loopIn, loopOut]; monoidal
  rw [ptrR_tensor, h, ptrR_whiskerRight, ptrR_whiskerLeft, ptrR_tcap_coevaluation, openHopf]
  simp

end RibbonTrace
end MathlibExt
