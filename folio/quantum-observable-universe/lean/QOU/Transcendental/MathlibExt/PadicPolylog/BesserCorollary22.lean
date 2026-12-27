/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.PadicPolylog.BesserCorollary22PerfectRing

/-!
# Besser, Corollary 2.2

Archimedean step: T3 `besser_corollary_2_2`

The case of a perfect field: there a norm-decreasing map `W → R` detects divisibility by `p`.

-- Ref: [besser2000] library/arxiv-math-0006051v1, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.PadicPolylog

open Finset Filter Topology WittVector

variable {p : ℕ} [hp : Fact p.Prime] {k : Type*} [Field k] [CharP k p]
  [PerfectRing k p] {R : Type*} [NormedCommRing R] [NormOneClass R] [NormedAlgebra ℚ_[p] R]
  [IsUltrametricDist R] [CompleteSpace R]

/-- **Besser, Corollary 2.2.** Let `p` be odd and `α` a root of unity in `W = WittVector p k` with
`1 - α` a unit. Then `Li_n(α) ∈ p^n W`, and `p^{-n} Li_n(α) ≡ -li_n(σ(α)) / (1 - α)` modulo `p`,
where `σ` is the inverse Frobenius.

The proof in the source uses that `α` has order prime to `p`. This is true for odd `p`; the source
needs only `p > n + 1`. For `p = 2` it fails for `α = -ζ` with `ζ` of odd order, and
`besser_corollary_2_2_of_pow_eq` covers the `α` of odd order.

Cited result: arxiv-math-0006051v1#corollary:2.2 -/
theorem besser_corollary_2_2 (hp2 : p ≠ 2) (ι : WittVector p k →+* R) (hι : ∀ w, ‖ι w‖ ≤ 1) {n : ℕ}
    (hn : 1 ≤ n) {Li : R → R} (hLi : IsColemanPolylog p n Li) {α : WittVector p k}
        (hα : IsUnit (1 - α))
    {N : ℕ} (hN : N ≠ 0) (hαN : α ^ N = 1) :
    ∃ y : WittVector p k, Li (ι α) = ι ((p : WittVector p k) ^ n * y) ∧
      constantCoeff y = -finitePolylog p n ((frobeniusEquiv k p).symm (constantCoeff α)) /
        (1 - constantCoeff α) := by
  simpa only [Ring.inverse_eq_inv', div_eq_inv_mul, mul_neg] using
    besser_corollary_2_2_of_detects hp2 ι hι
      (fun w m h => dvd_of_norm_map_le (Field.toIsField k) ι hι h) hn hLi hα hN hαN

end MathlibExt.PadicPolylog
