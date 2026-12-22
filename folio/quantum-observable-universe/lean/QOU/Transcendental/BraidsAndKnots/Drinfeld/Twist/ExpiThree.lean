import QOU.Transcendental.BraidsAndKnots.Drinfeld.Hexagon.HexagonRevMat
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Braided
import MathlibExt.Ribbon
import QOU.BraidsAndKnots.Drinfeld.TwistAlgebra
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Twist.ΒmatΒmat

/-!
# `Twist`, step 5 of 6: `expi_three`

Split from `QOU.Transcendental.BraidsAndKnots.Drinfeld.Twist` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 expi_three
-/

noncomputable section
namespace QOU.KZ.Drinfeld
open CategoryTheory MonoidalCategory Finset QOU.KZ.FuchsianFormal QOU.KZ.BlockResidues Obj
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

section TwistMat

variable (c : ℂ)

theorem expi_three {L : Type*} [Fintype L] [DecidableEq L] (A B C : EndL L) (cAB : Commute A B)
    (cAC : Commute A C) (cBC : Commute B C) :
    expi (A + B + (C + C)) = expi A * expi B * (expi C * expi C) := by
  rw [expi_add ((cAC.add_right cAC).add_left (cBC.add_right cBC)), expi_add cAB,
    expi_add (Commute.refl C)]

end TwistMat

end QOU.KZ.Drinfeld
