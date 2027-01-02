/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.RibbonModular
import Mathlib.Tactic.LinearCombination

set_option autoImplicit false

/-!
# Changing the twist of a ribbon category by a scalar grading

Let `C` be an `R`-linear ribbon category. A *scalar grading* gives every object `X` a unit
`χ X ∈ R` such that `χ X • f = χ Y • f` for every morphism `f : X ⟶ Y`, and `χ` is multiplicative on
tensor products, is `1` on the unit object and has the same value on `X` and its dual. Then
`χ X • θ_X` is another twist for the same braiding (`ScalarGrading.ribbon`). The trace on `X` is
multiplied by `χ X` and the Hopf link of `X` and `Y` by `χ X χ Y`, so a modular family stays a
modular family. The example in use is `χ X = ±1` by the parity of the number of strands.

**Status:** no sorry; no axioms beyond Lean's standard three.

-- Ref: [turaev1994] Turaev, Quantum Invariants of Knots and 3-Manifolds, de Gruyter 1994, Ch. I, II
-/

namespace MathlibExt

open CategoryTheory MonoidalCategory BraidedCategory BalancedCategory RibbonTrace

variable {R : Type*} [CommRing R]
variable {C : Type*} [Category C] [MonoidalCategory C] [RightRigidCategory C]
  [Preadditive C] [Linear R C] [MonoidalPreadditive C] [MonoidalLinear R C]

omit [RightRigidCategory C] in
theorem rightAdjointMate_smul {X Y : C} [HasRightDual X] [HasRightDual Y] (r : R) (f : X ⟶ Y) :
    (r • f)ᘁ = r • fᘁ := by
  simp only [rightAdjointMate, MonoidalLinear.smul_whiskerRight, MonoidalLinear.whiskerLeft_smul,
    Linear.comp_smul, Linear.smul_comp]

variable (C) in
/-- A unit of `R` for every object that is locally constant along morphisms and multiplicative. -/
structure ScalarGrading (χ : C → R) : Prop where
  unit : ∀ X, IsUnit (χ X)
  natural : ∀ {X Y : C} (f : X ⟶ Y), χ X • f = χ Y • f
  one : χ (𝟙_ C) = 1
  tensor : ∀ X Y, χ (X ⊗ Y) = χ X * χ Y
  dual : ∀ X, χ (Xᘁ) = χ X

variable [BraidedCategory C] [hC : RibbonCategory C] {χ : C → R}

/-- **The ribbon category with the twist `χ X • θ_X`** and the same braiding and duals. -/
@[reducible] def ScalarGrading.ribbon (h : ScalarGrading C χ) : RibbonCategory C where
  twist X := χ X • twist X
  twist_isIso X := by
    obtain ⟨u, hu⟩ := h.unit X
    haveI := BalancedCategory.twist_isIso X
    refine ⟨((u⁻¹ : Rˣ) : R) • inv (twist X), ?_, ?_⟩ <;>
      simp [← hu, Linear.smul_comp, Linear.comp_smul, smul_smul]
  twist_unit := by rw [h.one, one_smul, twist_unit]
  twist_naturality {X Y} f := by
    rw [Linear.smul_comp, Linear.comp_smul, twist_naturality, h.natural]
  twist_tensor X Y := by
    rw [h.tensor, twist_tensor, tensorHom_def, tensorHom_def, MonoidalLinear.smul_whiskerRight,
      MonoidalLinear.whiskerLeft_smul, Linear.smul_comp, Linear.comp_smul, Linear.comp_smul,
      Linear.comp_smul, Linear.comp_smul, Linear.comp_smul, smul_smul]
  twist_dual X := by
    show χ (Xᘁ) • twist (Xᘁ) = (χ X • twist X)ᘁ
    rw [rightAdjointMate_smul, h.dual, RibbonCategory.twist_dual]

theorem ScalarGrading.trR_eq (h : ScalarGrading C χ) {X : C} (f : X ⟶ X) :
    @trR C _ _ _ _ h.ribbon X f = χ X • trR f := by
  show η_ X Xᘁ ≫ ((f ≫ (χ X • twist X)) ▷ Xᘁ) ≫ (β_ X Xᘁ).hom ≫ ε_ X Xᘁ = _
  rw [Linear.comp_smul, MonoidalLinear.smul_whiskerRight, Linear.smul_comp, Linear.comp_smul]
  rfl

theorem ScalarGrading.dimR_eq (h : ScalarGrading C χ) (X : C) :
    @dimR C _ _ _ _ h.ribbon X = χ X • dimR X := h.trR_eq _

theorem ScalarGrading.sR_eq (h : ScalarGrading C χ) (X Y : C) :
    @sR C _ _ _ _ h.ribbon X Y = (χ X * χ Y) • sR X Y := by
  rw [← h.tensor]; exact h.trR_eq _

/-- A modular family stays a modular family for the changed twist. -/
theorem ScalarGrading.isModularFamily (h : ScalarGrading C χ) {I : Type*} [Fintype I] [DecidableEq I]
    {V : I → C} (hV : IsModularFamily R V) :
    letI := h.ribbon
    IsModularFamily R V := by
  obtain ⟨S, W, hS, hW⟩ := hV.nondegenerate
  have h1 := hV.simple
  have h2 := hV.unit_mem
  have h3 := hV.dual_mem
  have h4 := hV.dominates
  have h5 : ∀ i j, @sR C _ _ _ _ h.ribbon (V i) (V j) = (χ (V i) * χ (V j) * S i j) • 𝟙 (𝟙_ C) :=
    fun i j => by rw [h.sR_eq, hS, smul_smul]
  letI := h.ribbon
  refine ⟨h1, h2, h3, h4, fun i j => χ (V i) * χ (V j) * S i j,
      fun j k => Ring.inverse (χ (V j)) * Ring.inverse (χ (V k)) * W j k, fun i j => ?_, fun i k => ?_⟩
  · exact h5 i j
  · have : ∀ j, χ (V i) * χ (V j) * S i j * (Ring.inverse (χ (V j)) * Ring.inverse (χ (V k)) * W j k)
        = χ (V i) * Ring.inverse (χ (V k)) * (S i j * W j k) := fun j => by
      linear_combination (χ (V i) * Ring.inverse (χ (V k)) * (S i j * W j k)) *
        Ring.mul_inverse_cancel _ (h.unit (V j))
    rw [Finset.sum_congr rfl fun j _ => this j, ← Finset.mul_sum, hW]
    split_ifs with hik
    · rw [hik, mul_one, Ring.mul_inverse_cancel _ (h.unit _)]
    · rw [mul_zero]

end MathlibExt
