import QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal.Taylor47HNd

/-!
# `QBetaPerBlockChiClosedFormsReal`, step 18 of 38: `Taylor47.hf0_cd`

Split from `QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 Taylor47.hf0_cd
-/

namespace QOU.BraidKnot
open Topology
section QBetaTaylorOrders47
open Finset
lemma Taylor47.hf0_cd (n : ℕ) : ContDiffAt ℝ (n : ℕ) Taylor47.f0 1 :=
  ContDiffAt.div (by fun_prop) (by fun_prop) Taylor47.hDf1_ne
end QBetaTaylorOrders47
end QOU.BraidKnot
