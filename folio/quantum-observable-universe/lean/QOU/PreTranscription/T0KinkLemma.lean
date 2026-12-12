import QOU.PreTranscription.T0BraidClosureMarkov
import BraidKnotOctonion.BraidedTensorDual

/-!
# Stage `T0`: the positive kink lemma under `pivotalOfRibbon`

Convention.  `BalancedCategory.twist` is the positive twist with balancing
`θ_{X ⊗ Y} = M_{X,Y} ∘ (θ_X ⊗ θ_Y)` (`MathlibExt/Ribbon.lean`).  The pivotor of `pivotalOfRibbon`
is `θ_X ≫ drinfeldIso X`, so the pivotal trace inserts `θ`, not `θ⁻¹`.

**Result (`ptrRight_braiding_eq_twist`).** `ptr_V (β_{V,V}) = θ_V`, for the instance
`pivotalOfRibbon`.  Nothing is assumed.  Scope (a); no `sorry`; axioms `propext`, `Classical.choice`, `Quot.sound` only.

**Not proved here:** the negative curl `ptr_V (β_{V,V}⁻¹) = θ_V⁻¹`.  Under this pivotor the same
argument gives `ptr_V (β⁻¹) = θ_V ≫ (Drinfeld-evaluation kink of β⁻¹)`, and that kink is expected to
be `θ_V⁻²`; proving it needs the balancing axiom and `twist_dual`.  Open.
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T0KinkLemma

open CategoryTheory MonoidalCategory BraidedCategory _root_.MathlibExt QOU.MathlibExt
open QOU.PreTranscription.T0BraidClosureMarkov

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [RightRigidCategory C]
  [BraidedCategory C] [BalancedCategory C]

theorem ptrRight_braiding_eq_twist (V : C) :
    ptrRight (β_ V V).hom = BalancedCategory.twist V := by
  unfold ptrRight pivEv
  show _ ≫ _ ≫ _ ≫ _ ≫ _ ≫ (V ◁ (((BalancedCategory.twist V ≫ (drinfeldIso V).hom) ▷ _) ≫ _)) ≫ _ = _
  rw [comp_whiskerRight, Category.assoc, drinfeldIso, rightDualIso_hom_evaluation]
  -- the swapped evaluation is `β ≫ ε`
  have hε : (exactPairing_swap V Vᘁ).evaluation' = (β_ V Vᘁ).hom ≫ ε_ V Vᘁ := rfl
  -- key: with the twist removed, the kink is the identity
  have key : (ρ_ V).inv ≫ V ◁ η_ V Vᘁ ≫ (α_ V V Vᘁ).inv ≫ (β_ V V).hom ▷ Vᘁ ≫ (α_ V V Vᘁ).hom ≫
      V ◁ (exactPairing_swap V Vᘁ).evaluation' ≫ (ρ_ V).hom = 𝟙 V := by
    rw [hε, whiskerLeft_comp]
    have hex := hexagon_forward V V Vᘁ
    have h1 : (β_ V V).hom ▷ Vᘁ ≫ (α_ V V Vᘁ).hom ≫ V ◁ (β_ V Vᘁ).hom
        = (α_ V V Vᘁ).hom ≫ (β_ V (V ⊗ Vᘁ)).hom ≫ (α_ V Vᘁ V).hom := hex.symm
    have h2 : V ◁ η_ V Vᘁ ≫ (β_ V (V ⊗ Vᘁ)).hom = (β_ V (𝟙_ C)).hom ≫ η_ V Vᘁ ▷ V :=
      braiding_naturality_right V (η_ V Vᘁ)
    have h3 : (β_ V (𝟙_ C)).hom ≫ (λ_ V).hom = (ρ_ V).hom := braiding_leftUnitor V
    have h4 : η_ V Vᘁ ▷ V ≫ (α_ V Vᘁ V).hom ≫ V ◁ ε_ V Vᘁ = (λ_ V).hom ≫ (ρ_ V).inv :=
      ExactPairing.evaluation_coevaluation V Vᘁ
    calc (ρ_ V).inv ≫ V ◁ η_ V Vᘁ ≫ (α_ V V Vᘁ).inv ≫ (β_ V V).hom ▷ Vᘁ ≫ (α_ V V Vᘁ).hom ≫
          (V ◁ (β_ V Vᘁ).hom ≫ V ◁ ε_ V Vᘁ) ≫ (ρ_ V).hom
        = (ρ_ V).inv ≫ V ◁ η_ V Vᘁ ≫ (α_ V V Vᘁ).inv ≫
          ((β_ V V).hom ▷ Vᘁ ≫ (α_ V V Vᘁ).hom ≫ V ◁ (β_ V Vᘁ).hom) ≫ V ◁ ε_ V Vᘁ ≫ (ρ_ V).hom := by
          simp
      _ = (ρ_ V).inv ≫ V ◁ η_ V Vᘁ ≫ (α_ V V Vᘁ).inv ≫
          ((α_ V V Vᘁ).hom ≫ (β_ V (V ⊗ Vᘁ)).hom ≫ (α_ V Vᘁ V).hom) ≫ V ◁ ε_ V Vᘁ ≫ (ρ_ V).hom := by
          rw [h1]
      _ = (ρ_ V).inv ≫ (V ◁ η_ V Vᘁ ≫ (β_ V (V ⊗ Vᘁ)).hom) ≫ (α_ V Vᘁ V).hom ≫ V ◁ ε_ V Vᘁ ≫
          (ρ_ V).hom := by simp
      _ = (ρ_ V).inv ≫ (β_ V (𝟙_ C)).hom ≫ (η_ V Vᘁ ▷ V ≫ (α_ V Vᘁ V).hom ≫ V ◁ ε_ V Vᘁ) ≫
          (ρ_ V).hom := by rw [h2]; simp
      _ = 𝟙 V := by
          rw [h4]
          simp only [Category.assoc]
          simp
  set θ := BalancedCategory.twist V with hθ
  have n1 : (α_ V V Vᘁ).hom ≫ V ◁ (θ ▷ Vᘁ) = (V ◁ θ) ▷ Vᘁ ≫ (α_ V V Vᘁ).hom :=
    (associator_naturality_middle V θ Vᘁ).symm
  have n2 : (β_ V V).hom ≫ V ◁ θ = θ ▷ V ≫ (β_ V V).hom :=
    (braiding_naturality_left θ V).symm
  have n3 : (α_ V V Vᘁ).inv ≫ (θ ▷ V) ▷ Vᘁ = θ ▷ (V ⊗ Vᘁ) ≫ (α_ V V Vᘁ).inv :=
    (associator_inv_naturality_left θ V Vᘁ).symm
  have n4 : V ◁ η_ V Vᘁ ≫ θ ▷ (V ⊗ Vᘁ) = θ ▷ 𝟙_ C ≫ V ◁ η_ V Vᘁ :=
    whisker_exchange θ (η_ V Vᘁ)
  have n5 : (ρ_ V).inv ≫ θ ▷ 𝟙_ C = θ ≫ (ρ_ V).inv := (rightUnitor_inv_naturality θ).symm
  calc (ρ_ V).inv ≫ V ◁ η_ V Vᘁ ≫ (α_ V V Vᘁ).inv ≫ (β_ V V).hom ▷ Vᘁ ≫ (α_ V V Vᘁ).hom ≫
        V ◁ (θ ▷ Vᘁ ≫ (exactPairing_swap V Vᘁ).evaluation') ≫ (ρ_ V).hom
      = (ρ_ V).inv ≫ V ◁ η_ V Vᘁ ≫ (α_ V V Vᘁ).inv ≫ (β_ V V).hom ▷ Vᘁ ≫
        ((α_ V V Vᘁ).hom ≫ V ◁ (θ ▷ Vᘁ)) ≫ V ◁ (exactPairing_swap V Vᘁ).evaluation' ≫
          (ρ_ V).hom := by simp
    _ = (ρ_ V).inv ≫ V ◁ η_ V Vᘁ ≫ (α_ V V Vᘁ).inv ≫ ((β_ V V).hom ≫ V ◁ θ) ▷ Vᘁ ≫
        (α_ V V Vᘁ).hom ≫ V ◁ (exactPairing_swap V Vᘁ).evaluation' ≫ (ρ_ V).hom := by
      rw [n1]; simp
    _ = (ρ_ V).inv ≫ (V ◁ η_ V Vᘁ ≫ θ ▷ (V ⊗ Vᘁ)) ≫ (α_ V V Vᘁ).inv ≫ (β_ V V).hom ▷ Vᘁ ≫
        (α_ V V Vᘁ).hom ≫ V ◁ (exactPairing_swap V Vᘁ).evaluation' ≫ (ρ_ V).hom := by
      rw [n2, comp_whiskerRight]
      simp only [Category.assoc]
      rw [← Category.assoc (α_ V V Vᘁ).inv, n3]
      simp
    _ = θ ≫ 𝟙 V := by
      rw [n4, ← Category.assoc (ρ_ V).inv, ← Category.assoc _ (θ ▷ 𝟙_ C), n5, ← key]
      simp
    _ = θ := by simp

/-- **Markov II with the framing, unconditionally** (positive crossing): the partial trace of a
braid stabilised by `β_{V,V}` is the braid followed by `θ_V` on its last strand.  This is the
positive half of `T0CurlIsTwist.ptrRight_stabilise_pos`, with its `CurlIsTwist` hypothesis
discharged for `pivotalOfRibbon`. -/
theorem ptrRight_stabilise_twist {X V : C} (β : X ⊗ V ⟶ X ⊗ V) :
    ptrRight (stabilise β (β_ V V).hom) = β ≫ (X ◁ BalancedCategory.twist V) := by
  rw [ptrRight_stabilise, ptrRight_braiding_eq_twist]

end QOU.PreTranscription.T0KinkLemma
