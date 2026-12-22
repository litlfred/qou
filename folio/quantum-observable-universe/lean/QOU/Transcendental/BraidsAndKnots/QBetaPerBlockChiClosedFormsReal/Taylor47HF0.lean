import QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal.Taylor47HD7

/-!
# `QBetaPerBlockChiClosedFormsReal`, step 14 of 38: `Taylor47.hF0`

Split from `QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 Taylor47.hF0
-/

namespace QOU.BraidKnot
open Topology
section QBetaTaylorOrders47
open Finset

-- ===== Taylor derivative values via the Leibniz recurrence =====
lemma Taylor47.hF0 : iteratedDeriv 0 Taylor47.f0 1 = 0 := by
  rw [iteratedDeriv_zero]; exact delta_tau_M_surrogate_vanish_at_one
end QBetaTaylorOrders47
end QOU.BraidKnot
