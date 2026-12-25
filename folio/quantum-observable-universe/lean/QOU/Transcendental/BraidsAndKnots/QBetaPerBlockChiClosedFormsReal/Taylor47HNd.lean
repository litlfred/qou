import QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal.Taylor47IteratedDerivMulEqSum

/-!
# `QBetaPerBlockChiClosedFormsReal`, step 17 of 38: `Taylor47.hNd`

Split from `QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 Taylor47.hNd
-/

namespace QOU.BraidKnot
open Topology
section QBetaTaylorOrders47
open Finset

lemma Taylor47.hNd (j : ℕ) : iteratedDeriv j Taylor47.Nf 1 = ∑ m ∈ range 18, Taylor47.cN m * (m.descFactorial j : ℝ) := by
  rw [Taylor47.hNf_poly]; exact Taylor47.iteratedDeriv_polysum_one Taylor47.cN j 18
end QBetaTaylorOrders47
end QOU.BraidKnot
