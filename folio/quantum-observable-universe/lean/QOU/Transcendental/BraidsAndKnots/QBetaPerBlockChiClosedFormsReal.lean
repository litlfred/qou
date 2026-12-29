import QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal.Taylor47HF0
import QOU.Core.PascalReindex

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Transcendental & Calculus Companion for `QBetaPerBlockChiClosedForms`

Isolates the `HasDerivAt` / `deriv` / `iteratedDeriv` Taylor-coefficient proofs
(orders 1 through 7) and the `Real.sqrt`-bearing convention-C `markov_parameter`
(`CanonicalMarkovWeightsH3.explicitInstance`) behind `QOU/Transcendental/`
(owner ruling 2026-11-27, bean `qou-dk7p`), keeping
`QOU.BraidsAndKnots.QBetaPerBlockChiClosedForms`,
`QOU.BraidsAndKnots.QBetaCanonicalMarkovWeightsInstance`, and
`QOU.BraidsAndKnots.QBetaDeltaTauSurrogateOrder2` 100% untainted.

The earlier steps of this file are a chain of modules under `QBetaPerBlockChiClosedFormsReal/`, one
archimedean step each (issue #12834).

This file is split into a chain under `QBetaPerBlockChiClosedFormsReal/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; the steps after it import it, so import the chain end for the whole file.
Names and namespaces are unchanged, except that the file's private helpers are now public
under the `Taylor47.` prefix so later links can use them.

-/

namespace QOU.BraidKnot
open Topology
section QBetaTaylorOrders47
open Finset

-- helper 3: Pascal reindex — `Taylor47.pascal_reindex` is in `QOU.Core.PascalReindex`,
-- over a commutative ring (strangler ratchet `transcendental-per-theorem`).

lemma Taylor47.hNf_poly : Taylor47.Nf = fun x : ℝ => ∑ m ∈ range 18, Taylor47.cN m * x ^ m := by
  funext x; simp only [Taylor47.Nf, Taylor47.cN, Finset.sum_range_succ, Finset.sum_range_zero]; ring

lemma Taylor47.hDf1_ne : Taylor47.Df 1 ≠ 0 := by norm_num [Taylor47.Df]
lemma Taylor47.hDf_cd (n : ℕ) : ContDiffAt ℝ (n : ℕ) Taylor47.Df 1 := by unfold Taylor47.Df; fun_prop

end QBetaTaylorOrders47
end QOU.BraidKnot

namespace QOU.BraidKnot
open Topology

/-- **Witness (sanity check): the class is inhabited via `explicitInstance`.** -/
theorem is_inhabited :
    Nonempty CanonicalMarkovWeightsH3 :=
  ⟨CanonicalMarkovWeightsH3.explicitInstance⟩

end QOU.BraidKnot
