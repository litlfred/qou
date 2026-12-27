/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.PadicPolylog.BesserProposition21PerfectRing

/-!
# Besser, Proposition 2.1

Archimedean step: T3 `besser_proposition_2_1`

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

/-- **Besser, Proposition 2.1.** Let `W = WittVector p k` be embedded in a complete ultrametric
normed `ℚ_p`-algebra, and let `z ∈ W` with `1 - z` a unit. Then `Li_n(z) - Li_n(z^p) / p^n` lies in
`W`, and it reduces modulo `p` to `(1 - z^p)⁻¹ li_n(z)`.

The source takes `k` an algebraic closure of `𝔽_p`, `R = ℂ_p` and `|z| = |z - 1| = 1`. Here `k` is
any perfect field of characteristic `p`, and `z` need not be a unit.

Cited result: arxiv-math-0006051v1#proposition:2.1 -/
theorem besser_proposition_2_1 (ι : WittVector p k →+* R) (hι : ∀ w, ‖ι w‖ ≤ 1) {n : ℕ} {Li : R → R}
    (hLi : IsColemanPolylog p n Li) {z : WittVector p k} (hz : IsUnit (1 - z)) :
    ∃ y : WittVector p k,
      ι y = Li (ι z) - algebraMap ℚ_[p] R ((p : ℚ_[p]) ^ n)⁻¹ * Li (ι z ^ p) ∧
      constantCoeff y =
        (1 - constantCoeff z ^ p)⁻¹ * finitePolylog p n (constantCoeff z) := by
  simpa only [Ring.inverse_eq_inv'] using besser_proposition_2_1_of_detects ι hι
    (fun w m h => dvd_of_norm_map_le (Field.toIsField k) ι hι h) hLi hz

end MathlibExt.PadicPolylog
