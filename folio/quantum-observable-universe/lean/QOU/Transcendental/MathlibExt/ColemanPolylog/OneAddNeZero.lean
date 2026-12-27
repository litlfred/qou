/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.NormEqOneOfNear

/-!
# The disc of one avoids zero

Archimedean step: T3 `one_add_ne_zero`

Otherwise `‖x‖ = ‖-1‖ = 1`.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {K : Type*} [NontriviallyNormedField K] [NormedAlgebra ℚ_[p] K]
  [IsUltrametricDist K] [CompleteSpace K] {log : K → K}

/-- If `‖x‖ < 1`, then `1 + x ≠ 0`. -/
theorem one_add_ne_zero {x : K} (hx : ‖x‖ < 1) : 1 + x ≠ 0 := by
  have : ‖1 + x‖ = 1 := norm_eq_one_of_near (w := (1 : K)) (by simpa using hx) (by simp)
  exact norm_ne_zero_iff.1 (by rw [this]; exact one_ne_zero)

end MathlibExt.ColemanPolylog
