import QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal.Taylor47HN7

/-!
# `QBetaPerBlockChiClosedFormsReal`, step 28 of 38: `Taylor47.hF1`

Split from `QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 Taylor47.hF1
-/

namespace QOU.BraidKnot
open Topology
section QBetaTaylorOrders47
open Finset
lemma Taylor47.hF1 : iteratedDeriv 1 Taylor47.f0 1 = -5/6 := by
  have h := Taylor47.hleib 1
  simp only [Finset.sum_range_succ, Finset.sum_range_zero] at h
  set X := iteratedDeriv 1 Taylor47.f0 1 with hX
  norm_num [Nat.choose, Taylor47.hF0, Taylor47.hN1, Taylor47.hD0, Taylor47.hD1] at h
  linarith
end QBetaTaylorOrders47
end QOU.BraidKnot
