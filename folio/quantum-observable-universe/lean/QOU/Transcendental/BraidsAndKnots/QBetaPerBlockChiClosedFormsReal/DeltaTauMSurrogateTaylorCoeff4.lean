import QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal.Taylor47HF7

/-!
# `QBetaPerBlockChiClosedFormsReal`, step 35 of 38: `delta_tau_M_surrogate_taylor_coeff_4`

Split from `QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 delta_tau_M_surrogate_taylor_coeff_4
-/

namespace QOU.BraidKnot
open Topology
section QBetaTaylorOrders47
open Finset

-- ===== order-4..7 Taylor coefficients =====
/-- **Theorem (order-4 Taylor coefficient).** The 4-th Taylor coefficient at
`q = 1` of `delta_tau_M_surrogate` is `c_4`, via the iterated-Leibniz recurrence
on `f·D = N`, in the canonical (borromean) frame. Matches the regenerated
`qbeta-c3-multiblock-recursion-attack` witness. -/
theorem delta_tau_M_surrogate_taylor_coeff_4 :
    iteratedDeriv 4 delta_tau_M_surrogate 1 / 24 = 77 / 18 := by
  show iteratedDeriv 4 Taylor47.f0 1 / 24 = 77 / 18
  rw [Taylor47.hF4]; norm_num
end QBetaTaylorOrders47
end QOU.BraidKnot
