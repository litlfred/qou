/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset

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

Archimedean (§7c): the statement is about limits in `ℝ` and uses `Real.exp`.

Results.

* `abs_partialProd_le`: `|∏_{k<N} (1 + a_k)| ≤ exp (M / (1 - r))`.
* `dist_partialProd_succ_le`: consecutive partial products differ by at most
  `exp (M / (1 - r)) · M · r^N`.
* `partialProd_tail_exp_decay`: the limit `P` exists, and
  `|∏_{k<N} (1 + a_k) - P| ≤ C · exp (-c N)` for some `C, c > 0`.

-- Ref: [leitner2026] nuclear-interactions, conj:archimedean-remainder-exponential-decay
-/

namespace QOU.Transcendental.QBeta.ProductTailExpDecay

open Finset Filter Topology

/-- The `N`-th partial product of the ladder `∏ (1 + a_k)`. -/
noncomputable def partialProd (a : ℕ → ℝ) (N : ℕ) : ℝ := ∏ k ∈ range N, (1 + a k)

/-- `Σ_{k<N} r^k ≤ 1 / (1 - r)` for `0 ≤ r < 1`, in the form `(1 - r) Σ ≤ 1`. -/
theorem geom_sum_mul_le (r : ℝ) (hr0 : 0 ≤ r) (N : ℕ) :
    (1 - r) * ∑ k ∈ range N, r ^ k ≤ 1 := by
  rw [mul_neg_geom_sum]
  have := pow_nonneg hr0 N
  linarith

/-- **The partial products are uniformly bounded (standard).** -/
theorem abs_partialProd_le (a : ℕ → ℝ) (M r : ℝ) (hM : 0 ≤ M) (hr0 : 0 ≤ r) (hr1 : r < 1)
    (ha : ∀ k, |a k| ≤ M * r ^ k) (N : ℕ) :
    |partialProd a N| ≤ Real.exp (M / (1 - r)) := by
  unfold partialProd
  rw [Finset.abs_prod]
  calc ∏ k ∈ range N, |1 + a k| ≤ ∏ k ∈ range N, Real.exp (|a k|) := by
        apply Finset.prod_le_prod (fun k _ => abs_nonneg _)
        intro k _
        calc |1 + a k| ≤ |1| + |a k| := abs_add_le _ _
          _ = |a k| + 1 := by rw [abs_one]; ring
          _ ≤ Real.exp (|a k|) := Real.add_one_le_exp _
    _ = Real.exp (∑ k ∈ range N, |a k|) := (Real.exp_sum _ _).symm
    _ ≤ Real.exp (M / (1 - r)) := by
        apply Real.exp_le_exp.mpr
        have h1r : 0 < 1 - r := by linarith
        rw [le_div_iff₀ h1r]
        calc (∑ k ∈ range N, |a k|) * (1 - r) ≤ (∑ k ∈ range N, M * r ^ k) * (1 - r) :=
              mul_le_mul_of_nonneg_right (Finset.sum_le_sum fun k _ => ha k) h1r.le
          _ = M * ((1 - r) * ∑ k ∈ range N, r ^ k) := by rw [← Finset.mul_sum]; ring
          _ ≤ M * 1 := mul_le_mul_of_nonneg_left (geom_sum_mul_le r hr0 N) hM
          _ = M := mul_one M

/-- **Consecutive partial products are geometrically close (standard).** -/
theorem dist_partialProd_succ_le (a : ℕ → ℝ) (M r : ℝ) (hM : 0 ≤ M) (hr0 : 0 ≤ r)
    (hr1 : r < 1) (ha : ∀ k, |a k| ≤ M * r ^ k) (N : ℕ) :
    dist (partialProd a N) (partialProd a (N + 1)) ≤ (Real.exp (M / (1 - r)) * M) * r ^ N := by
  rw [Real.dist_eq]
  have e : partialProd a N - partialProd a (N + 1) = -(partialProd a N * a N) := by
    unfold partialProd; rw [Finset.prod_range_succ]; ring
  rw [e, abs_neg, abs_mul, mul_assoc]
  exact mul_le_mul (abs_partialProd_le a M r hM hr0 hr1 ha N) (ha N) (abs_nonneg _)
    (Real.exp_pos _).le

/-- **A geometrically small ladder has an exponentially small tail (standard).** If
`|a_k| ≤ M r^k` with `0 ≤ M` and `0 < r < 1`, the partial products `∏_{k<N} (1 + a_k)` converge
to some `P`, and there are `C, c > 0` with `|∏_{k<N} (1 + a_k) - P| ≤ C · exp (-c N)` for all
`N`. -/
theorem partialProd_tail_exp_decay (a : ℕ → ℝ) (M r : ℝ) (hM : 0 ≤ M) (hr0 : 0 < r)
    (hr1 : r < 1) (ha : ∀ k, |a k| ≤ M * r ^ k) :
    ∃ P : ℝ, Tendsto (partialProd a) atTop (𝓝 P) ∧
      ∃ C c : ℝ, 0 < C ∧ 0 < c ∧
        ∀ N : ℕ, |partialProd a N - P| ≤ C * Real.exp (-c * (N : ℝ)) := by
  set K := Real.exp (M / (1 - r)) * M with hK
  have hu := dist_partialProd_succ_le a M r hM hr0.le hr1 ha
  obtain ⟨P, hP⟩ := cauchySeq_tendsto_of_complete (cauchySeq_of_le_geometric r K hr1 hu)
  refine ⟨P, hP, (K + 1) / (1 - r), -Real.log r, ?_, ?_, ?_⟩
  · have : 0 ≤ K := mul_nonneg (Real.exp_pos _).le hM
    exact div_pos (by linarith) (by linarith)
  · have := Real.log_neg hr0 hr1
    linarith
  · intro N
    have hd := dist_le_of_le_geometric_of_tendsto r K hr1 hu hP N
    rw [Real.dist_eq] at hd
    have hexp : Real.exp (-(-Real.log r) * (N : ℝ)) = r ^ N := by
      rw [neg_neg, mul_comm, Real.exp_nat_mul, Real.exp_log hr0]
    rw [hexp]
    have h1r : 0 < 1 - r := by linarith
    have hrN : 0 ≤ r ^ N := pow_nonneg hr0.le N
    calc |partialProd a N - P| ≤ K * r ^ N / (1 - r) := hd
      _ ≤ (K + 1) * r ^ N / (1 - r) := by
          apply div_le_div_of_nonneg_right _ h1r.le
          nlinarith
      _ = (K + 1) / (1 - r) * r ^ N := by ring

end QOU.Transcendental.QBeta.ProductTailExpDecay
