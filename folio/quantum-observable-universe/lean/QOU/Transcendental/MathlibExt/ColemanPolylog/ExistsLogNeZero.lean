/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.IsLogBranchHasDerivAtOneAdd

/-!
# The logarithm is not zero near one

Archimedean step: T3 `exists_log_ne_zero`

Otherwise its derivative `1 / (1 + y)` would vanish.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {K : Type*} [NontriviallyNormedField K] [NormedAlgebra ℚ_[p] K]
  [IsUltrametricDist K] [CompleteSpace K] {log : K → K}

variable (p) in
include hp in
/-- There is `y` with `‖y‖ < 1` and `log (1 + y) ≠ 0`. -/
theorem exists_log_ne_zero (hl : IsLogBranch log) : ∃ y : K, ‖y‖ < 1 ∧ log (1 + y) ≠ 0 := by
  by_contra h
  push_neg at h
  have h1 := hl.hasDerivAt_one_add p (x := 0) (by simp)
  have h2 : HasDerivAt (fun x : K => log (1 + x)) 0 0 := by
    refine (hasDerivAt_const (0 : K) (0 : K)).congr_of_eventuallyEq ?_
    filter_upwards [Metric.ball_mem_nhds (0 : K) one_pos] with w hw
    exact h w (by simpa using hw)
  have := h1.unique h2
  simp at this

end MathlibExt.ColemanPolylog
