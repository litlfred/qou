/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import BraidKnotOctonion.PlancherelRowBound
import QOU.Transcendental.MathlibExt.DePoissonization.DecreasingSequence

/-!
# De-Poissonization of the Plancherel measure (Johansson 2001, Lemma 3.8)

The Plancherel measure of the diagrams with `n` boxes gives `λ` the mass `(dim λ)² / n!`; its
Poissonization with parameter `α` is the average of these measures with the weights `e^{-α} α^n / n!`.
Let `μ_N = N + 4 √(N log N)` and `ν_N = N - 4 √(N log N)`. There is a constant `C` with

`P^{μ_N}[λ_1 ≤ x_1, …, λ_k ≤ x_k] - C/N² ≤ P_N[λ_1 ≤ x_1, …, λ_k ≤ x_k]`
`  ≤ P^{ν_N}[λ_1 ≤ x_1, …, λ_k ≤ x_k] + C/N²`.

The probability for `n` boxes decreases with `n` (`PlancherelRowBound.rowSum_succ_le`, a count on
Young's lattice), and the Poisson weights concentrate near their mean (`dePoissonization`). The paper
obtains the first fact from the Robinson-Schensted correspondence; here it is read from the branching
rule. The constant depends neither on `k` nor on the `x_i`, and the condition `x_i ≤ N` of the paper is
not needed.

Archimedean step: T3 johansson_lemma_3_8 (the Poisson average of a decreasing sequence).

-- Ref: [johansson2001] Lemma 3.8.
-/

set_option autoImplicit false

namespace QOU.Transcendental.JohanssonDePoissonization

open MathlibExt.DePoissonization QOU.PlancherelRowBound QOU.QPlancherelProcess

/-- The Plancherel probability `P_n[λ_1 ≤ x_0, …, λ_k ≤ x_{k-1}]`: the sum of `(dim λ)² / n!` over the
diagrams `λ` with `n` boxes that satisfy the bounds. -/
noncomputable def plancherelProb (k : ℕ) (x : ℕ → ℕ) (n : ℕ) : ℝ :=
  ∑ μ : Level n with RowsLE k x μ.1,
    (QOU.Mathlib.numStandardYoungTableaux μ.1 : ℝ) ^ 2 / n.factorial

/-- **Johansson 2001, Lemma 3.8.** There is a constant `C` such that for all `N ≥ 1`, all `k` and all
bounds `x`, the Plancherel probability `P_N[λ_1 ≤ x_1, …, λ_k ≤ x_k]` lies between the Poissonized
probability at `N + 4 √(N log N)` minus `C / N²` and the one at `N - 4 √(N log N)` plus `C / N²`. The
Poissonized probabilities are convergent series for every real parameter.

Cited result: arxiv-math-9906120v3#lemma:3.8 -/
theorem johansson_lemma_3_8 :
    (∀ (k : ℕ) (x : ℕ → ℕ) (α : ℝ), Summable fun n => poissonWeight α n * plancherelProb k x n) ∧
    ∃ C : ℝ, ∀ N : ℕ, 0 < N → ∀ (k : ℕ) (x : ℕ → ℕ),
      ∑' n, poissonWeight (N + 4 * √(N * Real.log N)) n * plancherelProb k x n - C / (N : ℝ) ^ 2
        ≤ plancherelProb k x N ∧
      plancherelProb k x N
        ≤ ∑' n, poissonWeight (N - 4 * √(N * Real.log N)) n * plancherelProb k x n
          + C / (N : ℝ) ^ 2 := by
  have heq : ∀ k x n, plancherelProb k x n = (rowSum k x n : ℝ) / n.factorial := fun k x n => by
    rw [plancherelProb, rowSum, ← Finset.sum_div]; push_cast; rfl
  have h0 : ∀ k x n, 0 ≤ plancherelProb k x n := fun k x n => by rw [heq]; positivity
  have hanti : ∀ k x, Antitone (plancherelProb k x) := fun k x => antitone_nat_of_succ_le fun n => by
    rw [heq, heq, div_le_div_iff₀ (by positivity) (by positivity)]
    have h := Nat.mul_le_mul_right n.factorial (rowSum_succ_le k x n)
    rw [show (n + 1) * rowSum k x n * n.factorial = rowSum k x n * (n + 1).factorial by
      rw [Nat.factorial_succ]; ring] at h
    exact_mod_cast h
  have h1 : ∀ k x n, plancherelProb k x n ≤ 1 := fun k x n => by
    refine (hanti k x n.zero_le).trans ?_
    rw [heq, Nat.factorial_zero, Nat.cast_one, div_one]
    exact_mod_cast rowSum_zero_le k x
  obtain ⟨hs, C, hC⟩ := dePoissonization
  exact ⟨fun k x => hs _ (hanti k x) (h0 k x) (h1 k x),
    C, fun N hN k x => hC _ (hanti k x) (h0 k x) (h1 k x) N hN⟩

end QOU.Transcendental.JohanssonDePoissonization
