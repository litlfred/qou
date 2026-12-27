/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.Topology.Algebra.InfiniteSum.Real
import Mathlib.Tactic.Positivity

/-!
# The Chernoff bound for the Poisson weights

`poissonWeight α n = e^{-α} α^n / n!`. If `(α/N)^n ≤ (α/N)^N` for every `n` in a set `s`, then the
weights over `s` add up to at most `e^{N-α} (α/N)^N`. This covers `s = {n ≤ N}` when `α ≥ N`, and
`s = {n ≥ N}` when `α ≤ N`.

The reason: on `s` the weight of `n` is at most `(α/N)^N e^{-α} N^n / n!`, and `∑ N^n / n! = e^N`.

Archimedean step: T3 tsum_poissonWeight_le (the exponential series).
-/

set_option autoImplicit false

namespace MathlibExt.DePoissonization

/-- The Poisson weight `e^{-α} α^n / n!`. -/
noncomputable def poissonWeight (α : ℝ) (n : ℕ) : ℝ := Real.exp (-α) * (α ^ n / n.factorial)

/-- **Chernoff bound for the Poisson weights.** -/
theorem tsum_poissonWeight_le {α : ℝ} (hα : 0 ≤ α) {N : ℕ} (hN : 0 < N) (s : Set ℕ)
    (hs : ∀ n ∈ s, (α / N) ^ n ≤ (α / N) ^ N) :
    ∑' n, s.indicator (poissonWeight α) n ≤ Real.exp (N - α) * (α / N) ^ N := by
  have hN' : (0 : ℝ) < N := Nat.cast_pos.mpr hN
  have hexp : HasSum (fun n : ℕ => (N : ℝ) ^ n / n.factorial) (Real.exp N) := by
    rw [Real.exp_eq_exp_ℝ]
    exact NormedSpace.expSeries_div_hasSum_exp ℝ (N : ℝ)
  have hbig := hexp.mul_left (Real.exp (-α) * (α / N) ^ N)
  have hle : ∀ n, s.indicator (poissonWeight α) n
      ≤ Real.exp (-α) * (α / N) ^ N * ((N : ℝ) ^ n / n.factorial) := fun n => by
    by_cases hn : n ∈ s
    · rw [Set.indicator_of_mem hn, poissonWeight, mul_assoc]
      refine mul_le_mul_of_nonneg_left ?_ (Real.exp_pos _).le
      rw [← mul_div_assoc]
      refine div_le_div_of_nonneg_right ?_ (Nat.cast_nonneg _)
      calc α ^ n = (α / N) ^ n * (N : ℝ) ^ n := by rw [← mul_pow, div_mul_cancel₀ _ hN'.ne']
        _ ≤ _ := mul_le_mul_of_nonneg_right (hs n hn) (by positivity)
    · rw [Set.indicator_of_notMem hn]
      positivity
  have h0 : ∀ n, 0 ≤ s.indicator (poissonWeight α) n := fun n => by
    by_cases hn : n ∈ s
    · rw [Set.indicator_of_mem hn, poissonWeight]
      positivity
    · rw [Set.indicator_of_notMem hn]
  calc _ ≤ _ := (Summable.of_nonneg_of_le h0 hle hbig.summable).tsum_le_tsum hle hbig.summable
    _ = _ := by rw [hbig.tsum_eq, sub_eq_add_neg, Real.exp_add]; ring

end MathlibExt.DePoissonization
