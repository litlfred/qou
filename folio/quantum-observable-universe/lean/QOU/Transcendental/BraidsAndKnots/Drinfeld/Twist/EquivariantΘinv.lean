import QOU.Transcendental.BraidsAndKnots.Drinfeld.Hexagon.HexagonRevMat
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Braided
import MathlibExt.Ribbon
import QOU.BraidsAndKnots.Drinfeld.TwistAlgebra
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Twist

/-!
# `Twist`, step 1 of 6: `equivariant_θinv`

Split from `QOU.Transcendental.BraidsAndKnots.Drinfeld.Twist` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 equivariant_θinv
-/

noncomputable section
namespace QOU.KZ.Drinfeld
open CategoryTheory MonoidalCategory Finset QOU.KZ.FuchsianFormal QOU.KZ.BlockResidues Obj
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

section TwistMat

variable (c : ℂ)

theorem equivariant_θinv (X : Obj) : Equivariant (θinv c X) := by
  intro a ha
  rw [ρ_eq_diag, θinv]
  exact (commute_expi ((tsl_univ_comm_diag (L := Leaves X) a ha).symm.smul_right c).neg_right).eq

end TwistMat

end QOU.KZ.Drinfeld
