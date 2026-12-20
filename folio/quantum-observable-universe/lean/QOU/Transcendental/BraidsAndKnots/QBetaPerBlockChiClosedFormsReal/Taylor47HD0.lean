import QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal.Taylor47HDd

/-!
# `QBetaPerBlockChiClosedFormsReal`, step 6 of 38: `Taylor47.hD0`

Split from `QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 Taylor47.hD0
-/

namespace QOU.BraidKnot
open Topology
section QBetaTaylorOrders47
open Finset

-- ===== polynomial derivative values =====
lemma Taylor47.hD0 : iteratedDeriv 0 Taylor47.Df 1 = 12 := by
  rw [Taylor47.hDd]; simp [Taylor47.cD, Finset.sum_range_succ, Nat.descFactorial]; norm_num
end QBetaTaylorOrders47
end QOU.BraidKnot
