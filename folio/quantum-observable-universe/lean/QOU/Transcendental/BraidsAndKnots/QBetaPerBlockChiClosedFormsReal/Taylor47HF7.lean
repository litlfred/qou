import QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal.Taylor47HF6

/-!
# `QBetaPerBlockChiClosedFormsReal`, step 34 of 38: `Taylor47.hF7`

Split from `QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 Taylor47.hF7
-/

namespace QOU.BraidKnot
open Topology
section QBetaTaylorOrders47
open Finset
lemma Taylor47.hF7 : iteratedDeriv 7 Taylor47.f0 1 = 7359800/9 := by
  have h := Taylor47.hleib 7
  simp only [Finset.sum_range_succ, Finset.sum_range_zero] at h
  set X := iteratedDeriv 7 Taylor47.f0 1 with hX
  norm_num [Nat.choose, Taylor47.hF0, Taylor47.hF1, Taylor47.hF2, Taylor47.hF3, Taylor47.hF4, Taylor47.hF5, Taylor47.hF6, Taylor47.hN7, Taylor47.hD0, Taylor47.hD1, Taylor47.hD2, Taylor47.hD3, Taylor47.hD4, Taylor47.hD5, Taylor47.hD6, Taylor47.hD7] at h
  linarith
end QBetaTaylorOrders47
end QOU.BraidKnot
