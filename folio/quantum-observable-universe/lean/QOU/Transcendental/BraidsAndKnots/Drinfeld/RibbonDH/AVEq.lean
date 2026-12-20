import QOU.Transcendental.BraidsAndKnots.Drinfeld.RibbonDH.TwistVal
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Twist
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Linear
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Duals
import QOU.Transcendental.BraidsAndKnots.Drinfeld.BraidingVV
import BraidKnotOctonion.RibbonHeckeDimension
import Mathlib.Analysis.SpecialFunctions.Complex.Log

/-!
# `RibbonDH`, step 4 of 11: `aV_eq`

Split from `QOU.Transcendental.BraidsAndKnots.Drinfeld.RibbonDH` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 aV_eq
-/

noncomputable section
namespace QOU.KZ.Drinfeld
open QOU.KZ.DrinfeldAssociator CategoryTheory MonoidalCategory Finset QOU.KZ.FuchsianFormal QOU.KZ.BlockResidues Obj
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra
section Dimension
open QOU.MathlibExt _root_.MathlibExt BraidedCategory

variable (Ψ : Associator.{0}) (c : ℂ)

/-- `e^{3iπℏ/2}`, the twist of `V` (`θ_V = q^{C_V}` with `C_V = 3/2`). -/
def aV : ℂ := Complex.exp (Real.pi * Complex.I * (c * (3 / 2)))

theorem aV_eq : aV c = sV c ^ 3 := by
  unfold aV sV; rw [← Complex.exp_nat_mul]; ring_nf
end Dimension
end QOU.KZ.Drinfeld
end
