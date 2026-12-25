import QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal.Taylor47HD2

/-!
# `QBetaPerBlockChiClosedFormsReal`, step 9 of 38: `Taylor47.hD3`

Split from `QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 Taylor47.hD3
-/

namespace QOU.BraidKnot
open Topology
section QBetaTaylorOrders47
open Finset
lemma Taylor47.hD3 : iteratedDeriv 3 Taylor47.Df 1 = 6240 := by
  rw [Taylor47.hDd]; simp [Taylor47.cD, Finset.sum_range_succ, Nat.descFactorial]; norm_num
end QBetaTaylorOrders47
end QOU.BraidKnot
