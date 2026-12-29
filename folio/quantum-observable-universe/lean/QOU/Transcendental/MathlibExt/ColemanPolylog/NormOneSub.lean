/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.NormEqOfSubLt

/-!
# The norm of `1 - z` near zero

Archimedean step: T3 `norm_one_sub`

The norm is constant on balls.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {K : Type*} [NontriviallyNormedField K] [NormedAlgebra ℚ_[p] K]
  [IsUltrametricDist K] [CompleteSpace K]

/-- If `‖z‖ < 1`, then `‖1 - z‖ = 1`. -/
theorem norm_one_sub {z : K} (hz : ‖z‖ < 1) : ‖1 - z‖ = 1 := by
  rw [norm_eq_of_sub_lt (y := (1 : K)) (by simpa using hz), norm_one]

end MathlibExt.ColemanPolylog
