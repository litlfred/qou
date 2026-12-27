/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Topology.Algebra.InfiniteSum.Nonarchimedean
import QOU.Transcendental.MathlibExt.ColemanPolylog.ConvTendsto

/-!
# Convergence at a point

Archimedean step: T3 `Conv.summable`

In a complete ultrametric field a series converges as soon as its terms tend to `0`.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {K : Type*} [NontriviallyNormedField K] [IsUltrametricDist K]
variable [CompleteSpace K]

/-- A sequence that converges below `r` gives a summable series at every `x` with `‖x‖ < r`. -/
theorem Conv.summable {r : ℝ} {c : ℕ → K} (h : Conv r c) {x : K} (hx : ‖x‖ < r) :
    Summable fun j => c j * x ^ j := by
  refine NonarchimedeanAddGroup.summable_of_tendsto_cofinite_zero ?_
  rw [Nat.cofinite_eq_atTop, tendsto_zero_iff_norm_tendsto_zero]
  simpa using h.tendsto (norm_nonneg x) hx

end MathlibExt.ColemanPolylog
