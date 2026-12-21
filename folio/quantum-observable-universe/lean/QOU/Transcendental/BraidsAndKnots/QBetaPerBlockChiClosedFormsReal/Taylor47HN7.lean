import QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal.Taylor47HN6

/-!
# `QBetaPerBlockChiClosedFormsReal`, step 27 of 38: `Taylor47.hN7`

Split from `QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 Taylor47.hN7
-/

namespace QOU.BraidKnot
open Topology
section QBetaTaylorOrders47
open Finset
lemma Taylor47.hN7 : iteratedDeriv 7 Taylor47.Nf 1 = 14656320 := by
  rw [Taylor47.hNd]; simp [Taylor47.cN, Finset.sum_range_succ, Nat.descFactorial]; norm_num
end QBetaTaylorOrders47
end QOU.BraidKnot
