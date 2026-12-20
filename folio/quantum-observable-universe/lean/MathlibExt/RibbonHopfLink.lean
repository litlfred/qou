/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.RibbonTrace
import Mathlib.CategoryTheory.Monoidal.Linear

set_option autoImplicit false

/-!
# The Hopf-link invariant and the balancing formula

In a `R`-linear ribbon category the **Hopf-link invariant** of two objects is the ribbon trace of
the monodromy (double braiding), `sR X Y = trR (β_{X,Y} ≫ β_{Y,X})`. This file proves the
**balancing formula** in a form with no division:

* `twist_tensor_of_scalar`: if the twists of `X` and `Y` are scalars `a` and `b`, then
  `θ_{X ⊗ Y} = (a b) • (β_{X,Y} ≫ β_{Y,X})` (the Joyal–Street balancing axiom);
* `smul_sR_eq_trR_twist`: hence `(a b) • sR X Y = trR θ_{X ⊗ Y}`;
* `twist_eq_smul_of_iso`: a scalar twist transfers along an isomorphism;
* `trR_twist_split`: if `W ≅ P₁ ⊕ P₂` and the twist on `P_k` is the scalar `c_k`, then
  `trR θ_W = c₁ • dimR P₁ + c₂ • dimR P₂`;
* `smul_sR_eq_split`: together, `(a b) • sR X Y = c₁ • dimR P₁ + c₂ • dimR P₂` whenever
  `X ⊗ Y ≅ P₁ ⊕ P₂`.

This is the step that computes Hopf-link invariants from twists and fusion rules (bean `hkmt`).

-- Ref: [turaev1994] Turaev, Quantum Invariants of Knots and 3-Manifolds, de Gruyter 1994, Ch. I §1
-- Ref: [bakalov-kirillov2001] Bakalov–Kirillov, Lectures on Tensor Categories and Modular
--   Functors, AMS 2001, Thm. 3.1.19
-/

namespace MathlibExt

open CategoryTheory MonoidalCategory BraidedCategory BalancedCategory

namespace RibbonTrace

variable {R : Type*} [CommRing R]
variable {C : Type*} [Category C] [MonoidalCategory C] [BraidedCategory C] [RightRigidCategory C]
  [RibbonCategory C] [Preadditive C] [Linear R C] [MonoidalPreadditive C] [MonoidalLinear R C]

/-- The monodromy (double braiding) of `X` and `Y`. -/
noncomputable def monodromy (X Y : C) : X ⊗ Y ⟶ X ⊗ Y := (β_ X Y).hom ≫ (β_ Y X).hom

/-- The Hopf-link invariant: the ribbon trace of the monodromy. -/
noncomputable def sR (X Y : C) : 𝟙_ C ⟶ 𝟙_ C := trR (monodromy X Y)

theorem trR_smul {X : C} (r : R) (f : X ⟶ X) : trR (r • f) = r • trR f := by
  simp only [trR, Linear.smul_comp, MonoidalLinear.smul_whiskerRight, Linear.comp_smul]

/-- **Balancing with scalar twists**: `θ_{X ⊗ Y} = (a b) • (β_{X,Y} ≫ β_{Y,X})`. -/
theorem twist_tensor_of_scalar {X Y : C} {a b : R} (ha : twist X = a • 𝟙 X)
    (hb : twist Y = b • 𝟙 Y) : twist (X ⊗ Y) = (a * b) • monodromy X Y := by
  rw [twist_tensor, ha, hb, tensorHom_def, MonoidalLinear.smul_whiskerRight,
    MonoidalLinear.whiskerLeft_smul, Linear.smul_comp, Linear.comp_smul, id_whiskerRight,
    whiskerLeft_id, Category.id_comp]
  simp only [Linear.comp_smul, Category.comp_id, smul_smul, monodromy]

/-- `(a b) • sR X Y = trR θ_{X ⊗ Y}` when the twists of `X`, `Y` are the scalars `a`, `b`. -/
theorem smul_sR_eq_trR_twist {X Y : C} {a b : R} (ha : twist X = a • 𝟙 X)
    (hb : twist Y = b • 𝟙 Y) : (a * b) • sR X Y = trR (twist (X ⊗ Y)) := by
  rw [twist_tensor_of_scalar ha hb, trR_smul, sR]

omit [MonoidalPreadditive C] [MonoidalLinear R C] in
/-- A scalar twist transfers along an isomorphism. -/
theorem twist_eq_smul_of_iso {P Q : C} (e : P ≅ Q) {c : R} (h : twist Q = c • 𝟙 Q) :
    twist P = c • 𝟙 P := by
  calc twist P = twist P ≫ e.hom ≫ e.inv := by rw [e.hom_inv_id, Category.comp_id]
    _ = e.hom ≫ twist Q ≫ e.inv := by rw [← Category.assoc, twist_naturality, Category.assoc]
    _ = c • 𝟙 P := by
      rw [h, Linear.smul_comp, Linear.comp_smul, Category.id_comp, e.hom_inv_id]

/-- The trace of the twist on a retract with scalar twist `c` is `c • dimR P`. -/
theorem trR_twist_retract {W P : C} (i : P ⟶ W) (r : W ⟶ P) (h : i ≫ r = 𝟙 P) {c : R}
    (hc : twist P = c • 𝟙 P) : trR (twist W ≫ r ≫ i) = c • dimR P := by
  rw [← Category.assoc, twist_naturality r, Category.assoc, trR_comp_comm, Category.assoc, h,
    Category.comp_id, hc, trR_smul, dimR]

/-- **The twist trace over a splitting**: if `𝟙 W = r₁ ≫ i₁ + r₂ ≫ i₂` with `i_k ≫ r_k = 𝟙` and
`θ_{P_k} = c_k • 𝟙`, then `trR θ_W = c₁ • dimR P₁ + c₂ • dimR P₂`. -/
theorem trR_twist_split {W P₁ P₂ : C} (i₁ : P₁ ⟶ W) (r₁ : W ⟶ P₁) (i₂ : P₂ ⟶ W) (r₂ : W ⟶ P₂)
    (h₁ : i₁ ≫ r₁ = 𝟙 P₁) (h₂ : i₂ ≫ r₂ = 𝟙 P₂) (hW : r₁ ≫ i₁ + r₂ ≫ i₂ = 𝟙 W) {c₁ c₂ : R}
    (hc₁ : twist P₁ = c₁ • 𝟙 P₁) (hc₂ : twist P₂ = c₂ • 𝟙 P₂) :
    trR (twist W) = c₁ • dimR P₁ + c₂ • dimR P₂ := by
  rw [← trR_twist_retract i₁ r₁ h₁ hc₁, ← trR_twist_retract i₂ r₂ h₂ hc₂, ← trR_add,
    ← Preadditive.comp_add, hW, Category.comp_id]

/-- **The balancing formula**: if `X ⊗ Y ≅ P₁ ⊕ P₂` and all four twists are scalars, then
`(a b) • sR X Y = c₁ • dimR P₁ + c₂ • dimR P₂`. -/
theorem smul_sR_eq_split {X Y P₁ P₂ : C} (i₁ : P₁ ⟶ X ⊗ Y) (r₁ : X ⊗ Y ⟶ P₁)
    (i₂ : P₂ ⟶ X ⊗ Y) (r₂ : X ⊗ Y ⟶ P₂) (h₁ : i₁ ≫ r₁ = 𝟙 P₁) (h₂ : i₂ ≫ r₂ = 𝟙 P₂)
    (hW : r₁ ≫ i₁ + r₂ ≫ i₂ = 𝟙 (X ⊗ Y)) {a b c₁ c₂ : R} (ha : twist X = a • 𝟙 X)
    (hb : twist Y = b • 𝟙 Y) (hc₁ : twist P₁ = c₁ • 𝟙 P₁) (hc₂ : twist P₂ = c₂ • 𝟙 P₂) :
    (a * b) • sR X Y = c₁ • dimR P₁ + c₂ • dimR P₂ := by
  rw [smul_sR_eq_trR_twist ha hb, trR_twist_split i₁ r₁ i₂ r₂ h₁ h₂ hW hc₁ hc₂]

end RibbonTrace

end MathlibExt
