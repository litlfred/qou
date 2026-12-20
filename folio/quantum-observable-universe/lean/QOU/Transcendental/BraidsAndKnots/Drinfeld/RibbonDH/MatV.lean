import QOU.Transcendental.BraidsAndKnots.Drinfeld.RibbonDH
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Twist
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Linear
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Duals
import QOU.Transcendental.BraidsAndKnots.Drinfeld.BraidingVV
import BraidKnotOctonion.RibbonHeckeDimension
import Mathlib.Analysis.SpecialFunctions.Complex.Log
import QOU.Transcendental.BraidsAndKnots.Drinfeld.RibbonDH.AVEq

/-!
# `RibbonDH`, step 9 of 11: `θmat_V`

Split from `QOU.Transcendental.BraidsAndKnots.Drinfeld.RibbonDH` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 θmat_V
-/

noncomputable section
namespace QOU.KZ.Drinfeld
open QOU.KZ.DrinfeldAssociator CategoryTheory MonoidalCategory Finset QOU.KZ.FuchsianFormal QOU.KZ.BlockResidues Obj
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra
section Balanced
variable (Ψ : Associator.{0}) (c : ℂ) [hc : Fact (Transcendental ℚ c)]

end Balanced

section Ribbon

variable (Ψ : Associator.{0}) (c : ℂ) [hc : Fact (Transcendental ℚ c)]

/-- **`D_ℏ` is ribbon** (`ℏ` transcendental, any associator `Ψ`). -/
instance ribbon : MathlibExt.RibbonCategory (DH Ψ c) where
  twist_dual X := by
    apply eq_of_whiskerRight_comp_evaluation (X := X)
    rw [rightAdjointMate_comp_evaluation]
    apply hom_ext
    rw [comp_val, comp_val]
    exact eps_twist c (ε_ X Xᘁ)
end Ribbon
section Dimension
open QOU.MathlibExt _root_.MathlibExt BraidedCategory
variable (Ψ : Associator.{0}) (c : ℂ)

theorem θmat_V : θmat c V = aV c • 1 := by
  rw [θmat, casimir_V, smul_smul, expi_smul_one]; rfl
end Dimension
end QOU.KZ.Drinfeld
end
