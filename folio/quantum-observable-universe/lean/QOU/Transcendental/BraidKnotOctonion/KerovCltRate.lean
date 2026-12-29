/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.BraidKnotOctonion.KerovCltRate.KerovCltRate

/-!
# Kerov's central limit theorem with an error bound (Fulman 2003, Theorem 1.2)

Archimedean step: T3 `fulman_theorem_1_2`

Let `λ ⊢ n` be random with the Plancherel probability `d_λ²/n!`, and let `χ^λ(12)` be the character
of a transposition. The random variable `(n−1)/√2 · χ^λ(12)/d_λ` is close to a standard normal one:
the distribution functions differ by at most `7 n^{-1/4}`.

**Why.** By Frobenius' formula the variable is `√2/n` times the sum `C(λ)` of the contents of `λ`.
Along the Plancherel growth process `C` is a martingale: the content of the new cell has conditional
mean `0`. Its conditional variance is `q` at time `q`, the same number for all diagrams. So the
characteristic function of `C` is multiplied in every step by `1 − s² q/2`, up to an error from the
fourth moment, and the product is close to a Gaussian. Esseen's inequality turns this into a bound
for the distribution functions.

Fulman's proof is different: Stein's method for an exchangeable pair, with the constant `40.1`.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.PlancherelContentMoments

open Finset QOU.Mathlib QOU.BraidKnot.SpechtClassification
open MathlibExt.CharacterSecondMoment (nchar)

/-- **Fulman 2003, Theorem 1.2.** For `n ≥ 2` and every real `x₀`, with `λ ⊢ n` chosen from the
Plancherel measure `d_λ²/n!`,
`|P((n−1)/√2 · χ^λ(12)/dim λ ≤ x₀) − (2π)^{-1/2} ∫_{−∞}^{x₀} e^{−x²/2} dx| ≤ 40.1 n^{-1/4}`.
The dimension and the character are those of the Specht module over `ℂ`. The proof gives the better
constant `7` (`kerov_clt_rate`).

Cited result: arxiv-math-0305423v3#theorem:1.2 -/
theorem fulman_theorem_1_2 {n : ℕ} (hn : 2 ≤ n) (x₀ : ℝ) :
    |∑ μ : PartitionIndex n with
          (n - 1) / √2 * (nchar (spechtRepAt (k := ℂ) μ.2)
            (Equiv.swap ⟨0, by omega⟩ ⟨1, hn⟩)).re ≤ x₀,
          (Module.finrank ℂ (Specht.SpechtSubmodule (k := ℂ) μ.1) : ℝ) ^ 2 / n.factorial -
        (√(2 * Real.pi))⁻¹ * ∫ x in Set.Iic x₀, Real.exp (-x ^ 2 / 2)| ≤
      40.1 * (n : ℝ) ^ (-(1 / 4) : ℝ) := by
  have h := kerov_clt_rate (n := n) (a := ⟨0, by omega⟩) (b := ⟨1, hn⟩) (by simp [Fin.ext_iff]) x₀
  refine h.trans (mul_le_mul_of_nonneg_right (by norm_num) (by positivity))

end QOU.BraidKnot.PlancherelContentMoments
