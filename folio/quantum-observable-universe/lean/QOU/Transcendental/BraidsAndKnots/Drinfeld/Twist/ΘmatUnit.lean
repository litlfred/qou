import QOU.Transcendental.BraidsAndKnots.Drinfeld.Hexagon.HexagonRevMat
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Braided
import MathlibExt.Ribbon
import QOU.BraidsAndKnots.Drinfeld.TwistAlgebra
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Twist.ΘmatNatural

/-!
# `Twist`, step 3 of 6: `θmat_unit`

Split from `QOU.Transcendental.BraidsAndKnots.Drinfeld.Twist` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 θmat_unit
-/

noncomputable section
namespace QOU.KZ.Drinfeld
open CategoryTheory MonoidalCategory Finset QOU.KZ.FuchsianFormal QOU.KZ.BlockResidues Obj
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

section TwistMat

variable (c : ℂ)

theorem θmat_unit : θmat c unit = 1 := by
  have : (univ : Finset (Leaves unit)) = ∅ := Finset.univ_eq_empty
  have h0 : tsl (∅ : Finset (Leaves unit)) ∅ = 0 := by simp [tsl, blk]
  rw [θmat, this, h0, smul_zero]
  simp [expi]

end TwistMat

end QOU.KZ.Drinfeld
