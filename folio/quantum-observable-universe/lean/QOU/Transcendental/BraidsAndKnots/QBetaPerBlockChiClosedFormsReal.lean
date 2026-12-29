import QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal.Taylor47HF0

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

-- helper 3: Pascal reindex (proved green earlier)
lemma Taylor47.pascal_reindex (n : ℕ) (a b : ℕ → ℝ) :
    (∑ k ∈ range (n + 1), (n.choose k : ℝ) * a (k + 1) * b (n - k))
      + (∑ k ∈ range (n + 1), (n.choose k : ℝ) * a k * b (n - k + 1))
    = ∑ k ∈ range (n + 2), ((n + 1).choose k : ℝ) * a k * b (n + 1 - k) := by
  set Core := ∑ k ∈ range n, (n.choose (k + 1) : ℝ) * a (k + 1) * b (n - k) with hCore
  set S1 := ∑ k ∈ range (n + 1), (n.choose k : ℝ) * a (k + 1) * b (n - k) with hS1
  have hCoreExt : ∑ x ∈ range (n + 1), (n.choose (x + 1) : ℝ) * a (x + 1) * b (n - x) = Core := by
    rw [hCore, Finset.sum_range_succ]
    have hz : (n.choose (n + 1) : ℝ) = 0 := by
      exact_mod_cast Nat.choose_eq_zero_of_lt (Nat.lt_succ_self n)
    rw [hz]; ring
  have hT : (∑ k ∈ range (n + 2), ((n + 1).choose k : ℝ) * a k * b (n + 1 - k))
      = S1 + Core + a 0 * b (n + 1) := by
    rw [Finset.sum_range_succ' (fun k => ((n + 1).choose k : ℝ) * a k * b (n + 1 - k)) (n + 1)]
    simp only [Nat.succ_sub_succ, Nat.choose_zero_right, Nat.cast_one, Nat.sub_zero, one_mul]
    have hsplit : ∑ x ∈ range (n + 1), ((n + 1).choose (x + 1) : ℝ) * a (x + 1) * b (n - x)
        = S1 + Core := by
      rw [← hCoreExt, hS1, ← Finset.sum_add_distrib]
      apply Finset.sum_congr rfl
      intro x _
      rw [Nat.choose_succ_succ]; push_cast; ring
    rw [hsplit]
  have hS2 : (∑ k ∈ range (n + 1), (n.choose k : ℝ) * a k * b (n - k + 1))
      = Core + a 0 * b (n + 1) := by
    rw [Finset.sum_range_succ' (fun k => (n.choose k : ℝ) * a k * b (n - k + 1)) n, hCore]
    simp only [Nat.choose_zero_right, Nat.cast_one, Nat.sub_zero, one_mul]
    congr 1
    apply Finset.sum_congr rfl
    intro k hk
    have hk' : k < n := Finset.mem_range.mp hk
    rw [show n - (k + 1) + 1 = n - k from by omega]
  rw [hT, hS2]; ring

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
