import QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal.DeltaTauMSurrogateTaylorCoeff6

/-!
# `QBetaPerBlockChiClosedFormsReal`, step 38 of 38: `delta_tau_M_surrogate_taylor_coeff_7`

Split from `QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 delta_tau_M_surrogate_taylor_coeff_7
-/

namespace QOU.BraidKnot
open Topology
section QBetaTaylorOrders47
open Finset
/-- **Theorem (order-7 Taylor coefficient).** The 7-th Taylor coefficient at
`q = 1` of `delta_tau_M_surrogate` is `c_7`, via the iterated-Leibniz recurrence
on `f·D = N`, in the canonical (borromean) frame. Matches the regenerated
`qbeta-c3-multiblock-recursion-attack` witness. -/
theorem delta_tau_M_surrogate_taylor_coeff_7 :
    iteratedDeriv 7 delta_tau_M_surrogate 1 / 5040 = 26285 / 162 := by
  show iteratedDeriv 7 Taylor47.f0 1 / 5040 = 26285 / 162
  rw [Taylor47.hF7]; norm_num
end QBetaTaylorOrders47
end QOU.BraidKnot
