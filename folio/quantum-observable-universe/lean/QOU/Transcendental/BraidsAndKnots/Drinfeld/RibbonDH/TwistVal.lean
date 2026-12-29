import QOU.Transcendental.BraidsAndKnots.Drinfeld.RibbonDH.MatMulInv
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Twist
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Linear
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Duals
import QOU.Transcendental.BraidsAndKnots.Drinfeld.BraidingVV
import BraidKnotOctonion.RibbonHeckeDimension
import Mathlib.Analysis.SpecialFunctions.Complex.Log

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `RibbonDH`, step 3 of 11: `twist_val`

Split from `QOU.Transcendental.BraidsAndKnots.Drinfeld.RibbonDH` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 twist_val
-/

noncomputable section
namespace QOU.KZ.Drinfeld
open QOU.KZ.DrinfeldAssociator CategoryTheory MonoidalCategory Finset QOU.KZ.FuchsianFormal QOU.KZ.BlockResidues Obj
section Balanced
variable (Ψ : Associator.{0}) (c : ℂ) [hc : Fact (Transcendental ℚ c)]

/-- **`D_ℏ` is balanced**: `θ_X = exp(iπℏ Ω_X)`. -/
instance balanced : MathlibExt.BalancedCategory (DH Ψ c) where
  twist X := ⟨θmat c X, equivariant_θmat c X⟩
  twist_isIso X := ⟨⟨⟨θinv c X, equivariant_θinv c X⟩, hom_ext (θinv_mul_θmat c X),
    hom_ext (θmat_mul_θinv c X)⟩⟩
  twist_unit := hom_ext (θmat_unit c)
  twist_naturality f := hom_ext (θmat_natural c f)
  twist_tensor X Y := hom_ext (by
    rw [comp_val, comp_val]
    show θmat c (tensor X Y) = _
    rw [θmat_tensor]
    rfl)

theorem twist_val (X : DH Ψ c) : (MathlibExt.BalancedCategory.twist X).1 = θmat c X := rfl
end Balanced
end QOU.KZ.Drinfeld
end
