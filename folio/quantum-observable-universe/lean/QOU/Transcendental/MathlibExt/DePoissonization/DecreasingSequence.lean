/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import QOU.Transcendental.MathlibExt.DePoissonization.Exponent
import QOU.Transcendental.MathlibExt.DePoissonization.Sandwich

/-!
# De-Poissonization of a decreasing sequence

Let `1 ≥ F 0 ≥ F 1 ≥ ⋯ ≥ 0`, and let `P α = ∑ e^{-α} α^n / n! · F n`. There is a constant `C`, the same
for all such `F`, with

`P (N + 4 √(N log N)) - C / N² ≤ F N ≤ P (N - 4 √(N log N)) + C / N²` for all `N ≥ 1`.

When `4 √(N log N) ≤ N` this holds with `C = 1`, by `poisson_sandwich` and `chernoff_exponent`. The
remaining `N` are finitely many, since `log N / N` tends to `0`. For them the parameter
`N - 4 √(N log N)` is negative, `P` is not an average, and the bound `|P ν| ≤ e^{2|ν|}` gives a constant.

Archimedean step: T3 dePoissonization (the logarithm grows more slowly than the identity).
-/

set_option autoImplicit false

namespace MathlibExt.DePoissonization

/-- **De-Poissonization of a decreasing sequence with values in `[0, 1]`**, with one constant for all
sequences. The series converge for every real parameter. -/
theorem dePoissonization :
    (∀ F : ℕ → ℝ, Antitone F → (∀ n, 0 ≤ F n) → (∀ n, F n ≤ 1) →
      ∀ α : ℝ, Summable fun n => poissonWeight α n * F n) ∧
    ∃ C : ℝ, ∀ F : ℕ → ℝ, Antitone F → (∀ n, 0 ≤ F n) → (∀ n, F n ≤ 1) → ∀ N : ℕ, 0 < N →
      ∑' n, poissonWeight (N + 4 * √(N * Real.log N)) n * F n - C / (N : ℝ) ^ 2 ≤ F N ∧
      F N ≤ ∑' n, poissonWeight (N - 4 * √(N * Real.log N)) n * F n + C / (N : ℝ) ^ 2 := by
  -- the finitely many `N` for which the lower parameter may be negative
  obtain ⟨N₀, hN₀⟩ : ∃ N₀ : ℕ, ∀ N : ℕ, N₀ ≤ N → 4 * √(N * Real.log N) ≤ N := by
    have h := (Real.isLittleO_log_id_atTop.comp_tendsto tendsto_natCast_atTop_atTop).bound
      (show (0 : ℝ) < 1 / 16 by norm_num)
    obtain ⟨N₀, h⟩ := Filter.eventually_atTop.mp h
    refine ⟨N₀, fun N hN => ?_⟩
    have h1 : Real.log N ≤ 1 / 16 * N := by
      have h2 := h N hN
      simp only [Function.comp_apply, id_eq, Real.norm_eq_abs, Nat.abs_cast] at h2
      exact (le_abs_self _).trans h2
    have hN0 : (0 : ℝ) ≤ N := Nat.cast_nonneg N
    have h3 : √(N * Real.log N) ≤ N / 4 :=
      Real.sqrt_le_iff.mpr ⟨by positivity, by nlinarith⟩
    linarith
  -- the size of the Poisson sums for every real parameter
  have habs : ∀ F : ℕ → ℝ, (∀ n, 0 ≤ F n) → (∀ n, F n ≤ 1) → ∀ α : ℝ,
      (Summable fun n => poissonWeight α n * F n) ∧
      -(Real.exp (-α) * Real.exp |α|) ≤ ∑' n, poissonWeight α n * F n := by
    intro F h0 h1 α
    have hexp : HasSum (fun n : ℕ => |α| ^ n / n.factorial) (Real.exp |α|) := by
      rw [Real.exp_eq_exp_ℝ]
      exact NormedSpace.expSeries_div_hasSum_exp ℝ |α|
    have hbig := hexp.mul_left (Real.exp (-α))
    have hle : ∀ n, |poissonWeight α n * F n| ≤ Real.exp (-α) * (|α| ^ n / n.factorial) := by
      intro n
      rw [poissonWeight, abs_mul, abs_mul, abs_div, abs_pow, Nat.abs_cast,
        abs_of_pos (Real.exp_pos _), abs_of_nonneg (h0 n)]
      exact mul_le_of_le_one_right (by positivity) (h1 n)
    have hs : Summable fun n => poissonWeight α n * F n :=
      Summable.of_norm_bounded hbig.summable hle
    refine ⟨hs, ?_⟩
    rw [← hbig.tsum_eq, ← tsum_neg]
    exact hbig.summable.neg.tsum_le_tsum (fun n => (abs_le.mp (hle n)).1) hs
  refine ⟨fun F _ h0 h1 α => (habs F h0 h1 α).1, ?_⟩
  let B : ℕ → ℝ := fun N => (N : ℝ) ^ 2 * (1 +
    Real.exp (-(N - 4 * √(N * Real.log N))) * Real.exp |N - 4 * √(N * Real.log N)|)
  have hB : ∀ N, 0 ≤ B N := fun N => by positivity
  refine ⟨1 + ∑ N ∈ Finset.range N₀, B N, fun F hF h0 h1 N hN => ?_⟩
  have hN2 : (0 : ℝ) < (N : ℝ) ^ 2 := by positivity
  have hsum0 : 0 ≤ ∑ N ∈ Finset.range N₀, B N := Finset.sum_nonneg fun N _ => hB N
  have hC1 : 1 / (N : ℝ) ^ 2 ≤ (1 + ∑ N ∈ Finset.range N₀, B N) / (N : ℝ) ^ 2 :=
    div_le_div_of_nonneg_right (by linarith) hN2.le
  have ht0 : 0 ≤ 4 * √(N * Real.log N) := by positivity
  have hexpo := chernoff_exponent hN (t := 4 * √(N * Real.log N)) rfl
  constructor
  · have h := (poisson_sandwich hF h0 h1 (α := N + 4 * √(N * Real.log N)) (by positivity) hN).1
      (by linarith)
    linarith [hexpo.1]
  · by_cases hlow : 4 * √(N * Real.log N) ≤ N
    · have h := (poisson_sandwich hF h0 h1 (α := N - 4 * √(N * Real.log N)) (by linarith) hN).2
        (by linarith)
      linarith [hexpo.2 hlow]
    · have hmem : N ∈ Finset.range N₀ := Finset.mem_range.mpr (by
        by_contra hge
        exact hlow (hN₀ N (not_lt.mp hge)))
      have h2 : B N / (N : ℝ) ^ 2 ≤ (1 + ∑ N ∈ Finset.range N₀, B N) / (N : ℝ) ^ 2 :=
        div_le_div_of_nonneg_right
          (by linarith [Finset.single_le_sum (fun M _ => hB M) hmem]) hN2.le
      have h3 : B N / (N : ℝ) ^ 2 = 1 +
          Real.exp (-(N - 4 * √(N * Real.log N))) * Real.exp |N - 4 * √(N * Real.log N)| :=
        mul_div_cancel_left₀ _ hN2.ne'
      linarith [(habs F h0 h1 (N - 4 * √(N * Real.log N))).2, h1 N]

end MathlibExt.DePoissonization
