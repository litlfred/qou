import QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal.DeltaTauMSurrogateTaylorCoeff4

/-!
# `QBetaPerBlockChiClosedFormsReal`, step 36 of 38: `delta_tau_M_surrogate_taylor_coeff_5`

Split from `QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 delta_tau_M_surrogate_taylor_coeff_5
-/

namespace QOU.BraidKnot
open Topology
section QBetaTaylorOrders47
open Finset
/-- **Theorem (order-5 Taylor coefficient).** The 5-th Taylor coefficient at
`q = 1` of `delta_tau_M_surrogate` is `c_5`, via the iterated-Leibniz recurrence
on `f·D = N`, in the canonical (borromean) frame. Matches the regenerated
`qbeta-c3-multiblock-recursion-attack` witness. -/
theorem delta_tau_M_surrogate_taylor_coeff_5 :
    iteratedDeriv 5 delta_tau_M_surrogate 1 / 120 = 1349 / 108 := by
  show iteratedDeriv 5 Taylor47.f0 1 / 120 = 1349 / 108
  rw [Taylor47.hF5]; norm_num
end QBetaTaylorOrders47
end QOU.BraidKnot
