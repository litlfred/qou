import QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal.Taylor47HF1

/-!
# `QBetaPerBlockChiClosedFormsReal`, step 29 of 38: `Taylor47.hF2`

Split from `QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 Taylor47.hF2
-/

namespace QOU.BraidKnot
open Topology
section QBetaTaylorOrders47
open Finset
lemma Taylor47.hF2 : iteratedDeriv 2 Taylor47.f0 1 = 5/3 := by
  have h := Taylor47.hleib 2
  simp only [Finset.sum_range_succ, Finset.sum_range_zero] at h
  set X := iteratedDeriv 2 Taylor47.f0 1 with hX
  norm_num [Nat.choose, Taylor47.hF0, Taylor47.hF1, Taylor47.hN2, Taylor47.hD0, Taylor47.hD1, Taylor47.hD2] at h
  linarith
end QBetaTaylorOrders47
end QOU.BraidKnot
