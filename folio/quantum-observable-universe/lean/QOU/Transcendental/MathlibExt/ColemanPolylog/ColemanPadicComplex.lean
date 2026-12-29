/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.ColemanPolylog
import QOU.Transcendental.MathlibExt.ColemanPolylog.ExistsLogBranch
import QOU.Transcendental.MathlibExt.ColemanPolylog.IsColemanFieldComplex

/-!
# Coleman's theorem over the `p`-adic complex numbers

Archimedean step: T3 `coleman_padicComplex`

The general theorem applied to `ℂ_p`, together with the existence of a branch.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

attribute [-instance] UniformSpace.Completion.instNorm UniformSpace.Completion.instDist
  UniformSpace.Completion.instMetricSpace
  UniformSpace.Completion.instNormedAddCommGroup UniformSpace.Completion.instNormedRing
  UniformSpace.Completion.instNormedCommRing
  UniformSpace.Completion.instNormedFieldOfCompletableTopField

variable (p : ℕ) [hp : Fact p.Prime]

/-- **Besser–de Jeu, Theorem 2.7 (Coleman).** For every branch of the `p`-adic logarithm there is
exactly one sequence of functions `Li_n` on `ℂ_p` without `1` with the properties (1), (2) and (3),
and `Li_n(z) - p^{-n} Li_n(z^p)` on `‖z - 1‖ > p^{-1/(p-1)}` does not depend on the branch. The
first conjunct records that branches exist. The functions are extended by `0` to the excluded point
`1`.

Cited result: s0025-5718-07-02027-3#theorem:2.7 -/
theorem coleman_padicComplex :
    (∃ log : ℂ_[p] → ℂ_[p], IsLogBranch log) ∧
    (∀ log : ℂ_[p] → ℂ_[p], IsLogBranch log →
      ∃! Li : ℕ → ℂ_[p] → ℂ_[p], IsColemanSystem p log Li ∧ ∀ n, Li n 1 = 0) ∧
    ∀ log log' : ℂ_[p] → ℂ_[p], IsLogBranch log → IsLogBranch log' →
      ∀ Li Li' : ℕ → ℂ_[p] → ℂ_[p], IsColemanSystem p log Li → IsColemanSystem p log' Li' →
        ∀ n z, (p : ℝ) ^ (-(1 / ((p : ℝ) - 1))) < ‖z - 1‖ →
          Li n z - 1 / (p : ℂ_[p]) ^ n * Li n (z ^ p) =
            Li' n z - 1 / (p : ℂ_[p]) ^ n * Li' n (z ^ p) :=
  ⟨exists_logBranch p ℂ_[p], coleman_polylog (isColemanField_complex p)⟩

end MathlibExt.ColemanPolylog
