/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.NormEqOfSubLt

/-!
# Points near a unit are units

Archimedean step: T3 `norm_eq_one_of_near`

The norm is constant on balls.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {K : Type*} [NontriviallyNormedField K] [IsUltrametricDist K]

/-- If `‖z - w‖ < 1` and `‖w‖ = 1`, then `‖z‖ = 1`. -/
theorem norm_eq_one_of_near {z w : K} (h : ‖z - w‖ < 1) (hw : ‖w‖ = 1) : ‖z‖ = 1 := by
  rw [norm_eq_of_sub_lt (by rwa [hw]), hw]

end MathlibExt.ColemanPolylog
