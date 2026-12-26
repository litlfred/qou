/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import QOU.Transcendental.MathlibExt.DePoissonization.PoissonTail

/-!
# A Poisson average of a decreasing sequence

Let `1 ≥ F 0 ≥ F 1 ≥ ⋯ ≥ 0` and let `P α = ∑ e^{-α} α^n / n! · F n` be its Poisson average. With
`T = e^{N-α} (α/N)^N`,

* `P α ≤ F N + T` if `α ≥ N`;
* `F N ≤ P α + T` if `0 ≤ α ≤ N`.

In the first case the terms with `n ≥ N` contribute at most `F N`, and the terms with `n < N` at most
their total weight, which the Chernoff bound controls. The second case is the same with the two
ranges exchanged: the terms with `n ≤ N` have `F n ≥ F N`, and the weight they miss is at most `T`.

Archimedean step: T3 poisson_sandwich (summation of the exponential series).
-/

set_option autoImplicit false

namespace MathlibExt.DePoissonization

/-- **A Poisson average of a decreasing sequence with values in `[0, 1]` is close to the value at the
mean**, up to the Chernoff bound on one side. -/
theorem poisson_sandwich {F : ℕ → ℝ} (hF : Antitone F) (h0 : ∀ n, 0 ≤ F n) (h1 : ∀ n, F n ≤ 1)
    {α : ℝ} (hα : 0 ≤ α) {N : ℕ} (hN : 0 < N) :
    ((N : ℝ) ≤ α →
      ∑' n, poissonWeight α n * F n ≤ F N + Real.exp (N - α) * (α / N) ^ N) ∧
    (α ≤ N →
      F N ≤ ∑' n, poissonWeight α n * F n + Real.exp (N - α) * (α / N) ^ N) := by
  have hN' : (0 : ℝ) < N := Nat.cast_pos.mpr hN
  have hw : ∀ n, 0 ≤ poissonWeight α n := fun n => by unfold poissonWeight; positivity
  have hsum : HasSum (poissonWeight α) 1 := by
    have h : HasSum (fun n : ℕ => α ^ n / n.factorial) (Real.exp α) := by
      rw [Real.exp_eq_exp_ℝ]
      exact NormedSpace.expSeries_div_hasSum_exp ℝ α
    (have hsf := h.mul_left (Real.exp (-α)); simp only [← Real.exp_add, neg_add_cancel, Real.exp_zero] at hsf ⊢; exact hsf)
  have hwF : Summable fun n => poissonWeight α n * F n :=
    Summable.of_nonneg_of_le (fun n => mul_nonneg (hw n) (h0 n))
      (fun n => mul_le_of_le_one_right (hw n) (h1 n)) hsum.summable
  have hind : ∀ s : Set ℕ, Summable (s.indicator (poissonWeight α)) := fun s =>
    hsum.summable.indicator s
  constructor
  · intro h
    have hr : (1 : ℝ) ≤ α / N := (one_le_div hN').mpr h
    have ht := tsum_poissonWeight_le hα hN {n | n < N} fun n hn => pow_le_pow_right₀ hr (le_of_lt hn)
    have hle : ∀ n, poissonWeight α n * F n
        ≤ poissonWeight α n * F N + ({n | n < N} : Set ℕ).indicator (poissonWeight α) n := by
      intro n
      by_cases hn : n < N
      · rw [Set.indicator_of_mem (show n ∈ {n | n < N} from hn)]
        have h2 := mul_le_of_le_one_right (hw n) (h1 n)
        have h3 := mul_nonneg (hw n) (h0 N)
        linarith
      · rw [Set.indicator_of_notMem (show n ∉ {n | n < N} from hn), add_zero]
        exact mul_le_mul_of_nonneg_left (hF (not_lt.mp hn)) (hw n)
    have hs := hsum.mul_right (F N)
    have := hwF.tsum_le_tsum hle (hs.summable.add (hind _))
    rw [hs.summable.tsum_add (hind _), hs.tsum_eq, one_mul] at this
    linarith
  · intro h
    have hr : α / N ≤ 1 := (div_le_one hN').mpr h
    have ht := tsum_poissonWeight_le hα hN {n | N < n} fun n hn =>
      pow_le_pow_of_le_one (by positivity) hr (le_of_lt hn)
    have hle : ∀ n, poissonWeight α n * F N
        ≤ poissonWeight α n * F n + ({n | N < n} : Set ℕ).indicator (poissonWeight α) n := by
      intro n
      by_cases hn : N < n
      · rw [Set.indicator_of_mem (show n ∈ {n | N < n} from hn)]
        have h2 := mul_le_of_le_one_right (hw n) (h1 N)
        have h3 := mul_nonneg (hw n) (h0 n)
        linarith
      · rw [Set.indicator_of_notMem (show n ∉ {n | N < n} from hn), add_zero]
        exact mul_le_mul_of_nonneg_left (hF (not_lt.mp hn)) (hw n)
    have hs := hsum.mul_right (F N)
    have := hs.summable.tsum_le_tsum hle (hwF.add (hind _))
    rw [hwF.tsum_add (hind _), hs.tsum_eq, one_mul] at this
    linarith

end MathlibExt.DePoissonization
