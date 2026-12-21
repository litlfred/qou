import QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal.DeltaTauMSurrogateTaylorCoeff5

/-!
# `QBetaPerBlockChiClosedFormsReal`, step 37 of 38: `delta_tau_M_surrogate_taylor_coeff_6`

Split from `QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 delta_tau_M_surrogate_taylor_coeff_6
-/

namespace QOU.BraidKnot
open Topology
section QBetaTaylorOrders47
open Finset
/-- **Theorem (order-6 Taylor coefficient).** The 6-th Taylor coefficient at
`q = 1` of `delta_tau_M_surrogate` is `c_6`, via the iterated-Leibniz recurrence
on `f·D = N`, in the canonical (borromean) frame. Matches the regenerated
`qbeta-c3-multiblock-recursion-attack` witness. -/
theorem delta_tau_M_surrogate_taylor_coeff_6 :
    iteratedDeriv 6 delta_tau_M_surrogate 1 / 720 = -191 / 4 := by
  show iteratedDeriv 6 Taylor47.f0 1 / 720 = -191 / 4
  rw [Taylor47.hF6]; norm_num
end QBetaTaylorOrders47
end QOU.BraidKnot
