import QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal.Taylor47Hev

/-!
# `QBetaPerBlockChiClosedFormsReal`, step 20 of 38: `Taylor47.hleib`

Split from `QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 Taylor47.hleib
-/

namespace QOU.BraidKnot
open Topology
section QBetaTaylorOrders47
open Finset

lemma Taylor47.hleib (n : ℕ) : iteratedDeriv n Taylor47.Nf 1
    = ∑ k ∈ range (n + 1), (n.choose k : ℝ) * iteratedDeriv k Taylor47.f0 1 * iteratedDeriv (n - k) Taylor47.Df 1 := by
  rw [← Taylor47.hev.iteratedDeriv_eq n]
  exact Taylor47.iteratedDeriv_mul_eq_sum n 1 (Taylor47.hf0_cd n) (Taylor47.hDf_cd n)
end QBetaTaylorOrders47
end QOU.BraidKnot
