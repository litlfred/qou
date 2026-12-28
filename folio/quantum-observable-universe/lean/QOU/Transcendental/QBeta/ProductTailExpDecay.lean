/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.Core.ProductLadderBounds
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# A product ladder with geometrically small rungs has an exponentially small tail (bean `qou-ew5q`)

`conj:archimedean-remainder-exponential-decay` asks that the depth-`N` truncation of the
`Q_β` brane-tower product differ from its full value by at most `C · exp(-c N)`. The ladder is a
product `∏_k (1 + a_k)` with rung `a_k = c_k · b^k · ℏ_q^{2k}`. This file proves the analytic
part of that statement for every such product: if the rungs are geometrically small,
`|a_k| ≤ M · r^k` with `0 < r < 1`, then the partial products converge, and the distance of the
`N`-th partial product to the limit is at most `C · exp(-c N)` with `c = -log r`.

So the conjecture reduces to a bound on the rungs, `|c_k · b^k| ≤ M` with `r = ℏ_q²`. That bound is
a statement about the coefficients `c_k`, which are fixed only through `N = 5`; it is the part
that stays open. The limit here is the limit of the partial products, which answers the audit
note that the "exact" value was presupposed: under the rung bound it exists.

The algebraic steps are in `QOU.Core.ProductLadderBounds`.

Archimedean step: T3 partialProd_tail_exp_decay

-- Ref: [leitner2026] nuclear-interactions, conj:archimedean-remainder-exponential-decay
-/

namespace QOU.Transcendental.QBeta.ProductTailExpDecay

open Finset Filter Topology QOU.Core.ProductLadderBounds

/-- **A geometrically small ladder has an exponentially small tail (standard).** If
`|a_k| ≤ M r^k` with `0 ≤ M` and `0 < r < 1`, the partial products `∏_{k<N} (1 + a_k)` converge
to some `P`, and there are `C, c > 0` with `|∏_{k<N} (1 + a_k) - P| ≤ C · exp (-c N)` for all
`N`. -/
theorem partialProd_tail_exp_decay (a : ℕ → ℝ) (M r : ℝ) (hM : 0 ≤ M) (hr0 : 0 < r)
    (hr1 : r < 1) (ha : ∀ k, |a k| ≤ M * r ^ k) :
    ∃ P : ℝ, Tendsto (partialProd a) atTop (𝓝 P) ∧
      ∃ C c : ℝ, 0 < C ∧ 0 < c ∧
        ∀ N : ℕ, |partialProd a N - P| ≤ C * Real.exp (-c * (N : ℝ)) := by
  have h1r : 0 < 1 - r := by linarith
  -- uniform bound `|P_N| ≤ exp (M / (1 - r))`
  have hbound : ∀ N, |partialProd a N| ≤ Real.exp (M / (1 - r)) := by
    intro N
    refine (abs_partialProd_le a N).trans ?_
    calc ∏ k ∈ range N, (1 + |a k|) ≤ ∏ k ∈ range N, Real.exp (|a k|) := by
          apply Finset.prod_le_prod (fun k _ => by have := abs_nonneg (a k); linarith)
          intro k _
          have := Real.add_one_le_exp (|a k|)
          linarith
      _ = Real.exp (∑ k ∈ range N, |a k|) := (Real.exp_sum _ _).symm
      _ ≤ Real.exp (M / (1 - r)) := by
          apply Real.exp_le_exp.mpr
          rw [le_div_iff₀ h1r]
          calc (∑ k ∈ range N, |a k|) * (1 - r) ≤ (∑ k ∈ range N, M * r ^ k) * (1 - r) :=
                mul_le_mul_of_nonneg_right (Finset.sum_le_sum fun k _ => ha k) h1r.le
            _ = M * ((1 - r) * ∑ k ∈ range N, r ^ k) := by rw [← Finset.mul_sum]; ring
            _ ≤ M * 1 := mul_le_mul_of_nonneg_left (geom_sum_mul_le r hr0.le N) hM
            _ = M := mul_one M
  set K := Real.exp (M / (1 - r)) * M with hK
  have hu : ∀ N, dist (partialProd a N) (partialProd a (N + 1)) ≤ K * r ^ N := by
    intro N
    rw [Real.dist_eq, abs_partialProd_sub_succ, hK, mul_assoc]
    exact mul_le_mul (hbound N) (ha N) (abs_nonneg _) (Real.exp_pos _).le
  obtain ⟨P, hP⟩ := cauchySeq_tendsto_of_complete (cauchySeq_of_le_geometric r K hr1 hu)
  refine ⟨P, hP, (K + 1) / (1 - r), -Real.log r, ?_, ?_, ?_⟩
  · have : 0 ≤ K := mul_nonneg (Real.exp_pos _).le hM
    exact div_pos (by linarith) h1r
  · have := Real.log_neg hr0 hr1
    linarith
  · intro N
    have hd := dist_le_of_le_geometric_of_tendsto r K hr1 hu hP N
    rw [Real.dist_eq] at hd
    have hexp : Real.exp (-(-Real.log r) * (N : ℝ)) = r ^ N := by
      rw [neg_neg, mul_comm, Real.exp_nat_mul, Real.exp_log hr0]
    rw [hexp]
    have hrN : 0 ≤ r ^ N := pow_nonneg hr0.le N
    calc |partialProd a N - P| ≤ K * r ^ N / (1 - r) := hd
      _ ≤ (K + 1) * r ^ N / (1 - r) := by
          apply div_le_div_of_nonneg_right _ h1r.le
          nlinarith
      _ = (K + 1) / (1 - r) * r ^ N := by ring

end QOU.Transcendental.QBeta.ProductTailExpDecay
