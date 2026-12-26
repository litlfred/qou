/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.PadicPolylog.BesserCorollary22Periodic

/-!
# Besser, Corollary 2.2, over a perfect ring

Archimedean step: T3 `besser_corollary_2_2_of_detects`

A root of unity in `W` satisfies `α^{p^r} = α` for some `r ≥ 1` when `p` is odd.

-- Ref: [besser2000] library/arxiv-math-0006051v1, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.PadicPolylog

open Finset Filter Topology WittVector

variable {p : ℕ} [hp : Fact p.Prime] {k : Type*} [CommRing k] [CharP k p]
  [PerfectRing k p] {R : Type*} [NormedCommRing R] [NormOneClass R] [NormedAlgebra ℚ_[p] R]
  [IsUltrametricDist R] [CompleteSpace R]

/-- **Besser, Corollary 2.2, over a perfect ring.** Let `p` be odd, `k` a perfect commutative ring
of characteristic `p`, and `W = 𝕎 k → R` norm-decreasing and detecting divisibility by powers of
`p`. For a root of unity `α` in `W` with `1 - α` a unit, `Li_n(α)` lies in `p^n W`, and `p^{-n}
Li_n(α)` reduces to `-(1 - α)⁻¹ li_n(σ(α))` modulo `p`, with `σ` the inverse Frobenius. -/
theorem besser_corollary_2_2_of_detects (hp2 : p ≠ 2) (ι : WittVector p k →+* R)
    (hι : ∀ w, ‖ι w‖ ≤ 1)
    (hdet : ∀ (w : WittVector p k) (m : ℕ), ‖ι w‖ ≤ (p : ℝ) ^ (-m : ℤ) →
        (p : WittVector p k) ^ m ∣ w)
    {n : ℕ}
    (hn : 1 ≤ n) {Li : R → R} (hLi : IsColemanPolylog p n Li) {α : WittVector p k}
        (hα : IsUnit (1 - α))
    {N : ℕ} (hN : N ≠ 0) (hαN : α ^ N = 1) :
    ∃ y : WittVector p k, Li (ι α) = ι ((p : WittVector p k) ^ n * y) ∧
      constantCoeff y = -(Ring.inverse (1 - constantCoeff α) *
        finitePolylog p n ((frobeniusEquiv k p).symm (constantCoeff α))) := by
  obtain ⟨r, hr, hαr⟩ := exists_pow_eq_self hp2 hN hαN
  exact besser_corollary_2_2_of_pow_eq ι hι hdet hn hLi hα hr hαr

end MathlibExt.PadicPolylog
