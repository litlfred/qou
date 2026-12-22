import QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal.Taylor47HF3

/-!
# `QBetaPerBlockChiClosedFormsReal`, step 31 of 38: `Taylor47.hF4`

Split from `QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 Taylor47.hF4
-/

namespace QOU.BraidKnot
open Topology
section QBetaTaylorOrders47
open Finset
lemma Taylor47.hF4 : iteratedDeriv 4 Taylor47.f0 1 = 308/3 := by
  have h := Taylor47.hleib 4
  simp only [Finset.sum_range_succ, Finset.sum_range_zero] at h
  set X := iteratedDeriv 4 Taylor47.f0 1 with hX
  norm_num [Nat.choose, Taylor47.hF0, Taylor47.hF1, Taylor47.hF2, Taylor47.hF3, Taylor47.hN4, Taylor47.hD0, Taylor47.hD1, Taylor47.hD2, Taylor47.hD3, Taylor47.hD4] at h
  linarith
end QBetaTaylorOrders47
end QOU.BraidKnot
