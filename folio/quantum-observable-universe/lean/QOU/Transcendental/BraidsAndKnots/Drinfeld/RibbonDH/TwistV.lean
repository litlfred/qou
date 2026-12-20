import QOU.Transcendental.BraidsAndKnots.Drinfeld.RibbonDH.MatV
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Twist
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Linear
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Duals
import QOU.Transcendental.BraidsAndKnots.Drinfeld.BraidingVV
import BraidKnotOctonion.RibbonHeckeDimension
import Mathlib.Analysis.SpecialFunctions.Complex.Log
import QOU.Transcendental.BraidsAndKnots.Drinfeld.RibbonDH.AVEq
import QOU.Transcendental.BraidsAndKnots.Drinfeld.RibbonDH.HeckeDH

/-!
# `RibbonDH`, step 10 of 11: `twist_V`

Split from `QOU.Transcendental.BraidsAndKnots.Drinfeld.RibbonDH` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 twist_V
-/

noncomputable section
namespace QOU.KZ.Drinfeld
open QOU.KZ.DrinfeldAssociator CategoryTheory MonoidalCategory Finset QOU.KZ.FuchsianFormal QOU.KZ.BlockResidues Obj
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra
section Dimension
open QOU.MathlibExt _root_.MathlibExt BraidedCategory
variable (Ψ : Associator.{0}) (c : ℂ)
variable [hc : Fact (Transcendental ℚ c)]

/-- **The twist of `V`** is the scalar `e^{3iπℏ/2}`. -/
theorem twist_V : BalancedCategory.twist (Vd Ψ c) = aV c • 𝟙 (Vd Ψ c) :=
  hom_ext (θmat_V c)
end Dimension
end QOU.KZ.Drinfeld
end
