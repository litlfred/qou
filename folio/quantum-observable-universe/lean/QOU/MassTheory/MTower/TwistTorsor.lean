import MathlibExt.Ribbon

/-!
# QOU.MassTheory.MTower.TwistTorsor

**Two balancing twists differ by a monoidal automorphism of the identity** (2026-12-13).

In a braided monoidal category, let `θ` and `θ'` be two balancing twists
(`MathlibExt.BalancedCategory`). Their ratio `ψ_X = θ'_X ≫ θ_X⁻¹` is

* natural (`ratio_naturality`), with `ψ_𝟙 = 𝟙` (`ratio_unit`);
* **monoidal**, `ψ_{X ⊗ Y} = ψ_X ⊗ ψ_Y` (`ratio_tensor`): the double braidings in the two balancing
  axioms cancel, because the double braiding is natural;
* compatible with duality, `ψ_{Xᘁ} = (ψ_X)ᘁ`, when both twists are ribbon (`ratio_dual`).

So the ribbon structures on a braided rigid category, when there is one, form a torsor under the
group of duality-compatible monoidal automorphisms of the identity. For `U_q(sl₂)` that group,
restricted to ribbon elements, is `ℤ/2` (Snyder–Tingley 2009, Thm 5.11: ribbon elements are
`s(φ)X⁻²` with `φ` a character of `P/Q` of order at most 2; cited, not proved here); for `sl₃`
it is trivial. This file proves the torsor statement only. Whether the slot-level orientation bit
of `PolarisationFromVermaWeights` is this ribbon bit is not shown.

No braiding beyond `BraidedCategory`, no `sorry`, no axiom, no measured input.
-/

set_option autoImplicit false

namespace QOU.MTower.TwistTorsor

open CategoryTheory MonoidalCategory MathlibExt

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]

/-- The ratio of two twists. -/
noncomputable def ratio (B B' : BalancedCategory C) (X : C) : X ⟶ X :=
  haveI := B.twist_isIso X
  B'.twist X ≫ inv (B.twist X)

/-- The double braiding is natural. -/
theorem doubleBraiding_naturality {X Y X' Y' : C} (f : X ⟶ X') (g : Y ⟶ Y') :
    (f ⊗ₘ g) ≫ (β_ X' Y').hom ≫ (β_ Y' X').hom = (β_ X Y).hom ≫ (β_ Y X).hom ≫ (f ⊗ₘ g) := by
  rw [← Category.assoc, BraidedCategory.braiding_naturality, Category.assoc,
    BraidedCategory.braiding_naturality]

theorem ratio_naturality (B B' : BalancedCategory C) {X Y : C} (f : X ⟶ Y) :
    ratio B B' X ≫ f = f ≫ ratio B B' Y := by
  haveI := B.twist_isIso X
  haveI := B.twist_isIso Y
  have h : inv (B.twist X) ≫ f = f ≫ inv (B.twist Y) := by
    rw [IsIso.inv_comp_eq, ← Category.assoc, B.twist_naturality, Category.assoc,
      IsIso.hom_inv_id, Category.comp_id]
  unfold ratio
  rw [Category.assoc, h, ← Category.assoc, B'.twist_naturality, Category.assoc]

theorem ratio_unit (B B' : BalancedCategory C) : ratio B B' (𝟙_ C) = 𝟙 (𝟙_ C) := by
  unfold ratio
  simp [B.twist_unit, B'.twist_unit]

/-- **The ratio of two twists is monoidal.** -/
theorem ratio_tensor (B B' : BalancedCategory C) (X Y : C) :
    ratio B B' (X ⊗ Y) = ratio B B' X ⊗ₘ ratio B B' Y := by
  haveI := B.twist_isIso X
  haveI := B.twist_isIso Y
  haveI := B.twist_isIso (X ⊗ Y)
  unfold ratio
  rw [IsIso.comp_inv_eq, B'.twist_tensor, B.twist_tensor]
  rw [reassoc_of% (doubleBraiding_naturality (B'.twist X ≫ inv (B.twist X))
    (B'.twist Y ≫ inv (B.twist Y))), tensorHom_comp_tensorHom]
  simp

section Ribbon

variable [RightRigidCategory C]

/-- **Duality compatibility**: when both twists are ribbon, so is their ratio. -/
theorem ratio_dual (R R' : RibbonCategory C) (X : C) :
    ratio R.toBalancedCategory R'.toBalancedCategory (Xᘁ) =
      (ratio R.toBalancedCategory R'.toBalancedCategory X)ᘁ := by
  haveI := R.twist_isIso X
  haveI := R.twist_isIso (Xᘁ)
  have hinv : inv (R.twist (Xᘁ)) = (inv (R.twist X))ᘁ := by
    rw [IsIso.inv_eq_of_hom_inv_id]
    rw [R.twist_dual, ← comp_rightAdjointMate, IsIso.inv_hom_id, rightAdjointMate_id]
  have hc : inv (R.twist X) ≫ R'.twist X = R'.twist X ≫ inv (R.twist X) :=
    (R'.twist_naturality (inv (R.twist X))).symm
  unfold ratio
  rw [hinv, R'.twist_dual, ← comp_rightAdjointMate, hc]

end Ribbon


end QOU.MTower.TwistTorsor
