import QOU.Transcendental.BraidsAndKnots.Drinfeld.Hexagon.HexagonRevMat
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Braided
import MathlibExt.Ribbon
import QOU.BraidsAndKnots.Drinfeld.TwistAlgebra
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Twist.ΘmatUnit

/-!
# `Twist`, step 4 of 6: `βmat_βmat`

Split from `QOU.Transcendental.BraidsAndKnots.Drinfeld.Twist` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 βmat_βmat
-/

noncomputable section
namespace QOU.KZ.Drinfeld
open CategoryTheory MonoidalCategory Finset QOU.KZ.FuchsianFormal QOU.KZ.BlockResidues Obj
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

section TwistMat

variable (c : ℂ)

theorem βmat_βmat (X Y : Obj) :
    βmat c Y X * βmat c X Y = expi (c • tsl (bL X Y) (bR X Y)) * expi (c • tsl (bL X Y) (bR X Y)) := by
  have hL : (bL Y X).map (swapLegs X Y).symm.toEmbedding = bR X Y := by
    ext k; rcases k with k | k <;> simp [bL, bR, swapLegs]
  have hR : (bR Y X).map (swapLegs X Y).symm.toEmbedding = bL X Y := by
    ext k; rcases k with k | k <;> simp [bL, bR, swapLegs]
  rw [βmat, βmat, Matrix.mul_assoc, ← Matrix.mul_assoc (expi _) (reidx _), expi_tsl_mul_reidx, hL,
    hR, tsl_comm (disj_bLR X Y).symm, ← Matrix.mul_assoc, ← Matrix.mul_assoc, reidx_mul,
    show swapLegs Y X = (swapLegs X Y).symm from (Equiv.sumComm_symm _ _).symm,
    Equiv.self_trans_symm, reidx_refl, Matrix.one_mul]

end TwistMat

end QOU.KZ.Drinfeld
