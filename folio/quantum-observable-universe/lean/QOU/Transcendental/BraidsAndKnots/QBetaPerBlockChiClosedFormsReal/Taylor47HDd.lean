import QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal.Taylor47HDfPoly

/-!
# `QBetaPerBlockChiClosedFormsReal`, step 5 of 38: `Taylor47.hDd`

Split from `QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 Taylor47.hDd
-/

namespace QOU.BraidKnot
open Topology
section QBetaTaylorOrders47
open Finset
lemma Taylor47.hDd (j : ℕ) : iteratedDeriv j Taylor47.Df 1 = ∑ m ∈ range 11, Taylor47.cD m * (m.descFactorial j : ℝ) := by
  rw [Taylor47.hDf_poly]; exact Taylor47.iteratedDeriv_polysum_one Taylor47.cD j 11
end QBetaTaylorOrders47
end QOU.BraidKnot
