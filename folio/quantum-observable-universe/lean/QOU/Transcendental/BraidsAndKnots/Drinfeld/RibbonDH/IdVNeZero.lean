import QOU.Transcendental.BraidsAndKnots.Drinfeld.RibbonDH.EndUnitEq
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Twist
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Linear
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Duals
import QOU.Transcendental.BraidsAndKnots.Drinfeld.BraidingVV
import BraidKnotOctonion.RibbonHeckeDimension
import Mathlib.Analysis.SpecialFunctions.Complex.Log
import QOU.Transcendental.BraidsAndKnots.Drinfeld.RibbonDH.HeckeDH

/-!
# `RibbonDH`, step 7 of 11: `id_V_ne_zero`

Split from `QOU.Transcendental.BraidsAndKnots.Drinfeld.RibbonDH` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 id_V_ne_zero
-/

noncomputable section
namespace QOU.KZ.Drinfeld
open QOU.KZ.DrinfeldAssociator CategoryTheory MonoidalCategory Finset QOU.KZ.FuchsianFormal QOU.KZ.BlockResidues Obj
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra
section Dimension
open QOU.MathlibExt _root_.MathlibExt BraidedCategory
variable (Ψ : Associator.{0}) (c : ℂ)
variable [hc : Fact (Transcendental ℚ c)]

omit hc in
theorem id_V_ne_zero : 𝟙 (Vd Ψ c) ≠ 0 := by
  intro h
  have := congrArg Subtype.val h
  rw [id_val, zero_val] at this
  exact one_ne_zero this
end Dimension
end QOU.KZ.Drinfeld
end
