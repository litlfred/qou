import QOU.Transcendental.BraidsAndKnots.Drinfeld.Hexagon.HexagonRevMat
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Braided
import MathlibExt.Ribbon
import QOU.BraidsAndKnots.Drinfeld.TwistAlgebra
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Twist.ExpiThree

/-!
# `Twist`, step 6 of 6: `θmat_tensor`

Split from `QOU.Transcendental.BraidsAndKnots.Drinfeld.Twist` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 θmat_tensor
-/

noncomputable section
namespace QOU.KZ.Drinfeld
open CategoryTheory MonoidalCategory Finset QOU.KZ.FuchsianFormal QOU.KZ.BlockResidues Obj
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

section TwistMat

variable (c : ℂ)

theorem θmat_tensor (X Y : Obj) :
    θmat c (tensor X Y) = kron (θmat c X) (θmat c Y) * βmat c Y X * βmat c X Y := by
  have d := disj_bLR X Y
  have hk : kron (θmat c X) (θmat c Y) =
      expi (c • tsl (bL X Y) (bL X Y)) * expi (c • tsl (bR X Y) (bR X Y)) := by
    rw [← Matrix.mul_one (θmat c X), ← Matrix.one_mul (θmat c Y), ← kron_mul, θmat, θmat,
      kron_expi_one, one_kron_expi, kron_smul_left, kron_smul_right, kron_tsl_one, one_kron_tsl]
    rfl
  rw [Matrix.mul_assoc, βmat_βmat, hk, θmat, univ_tensor, tsl_union_self d, smul_add, smul_add, smul_add]
  exact expi_three _ _ _ ((tsl_self_comm_self d).smul_left c |>.smul_right c)
    ((tsl_self_comm_tsl d).smul_left c |>.smul_right c)
    ((tsl_self_comm_tsl' d).smul_left c |>.smul_right c)

end TwistMat

end QOU.KZ.Drinfeld
