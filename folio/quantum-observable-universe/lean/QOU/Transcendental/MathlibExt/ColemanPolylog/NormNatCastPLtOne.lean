/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.PadicPolylog.ExistsIsColemanPolylog

/-!
# The norm of `p`

Archimedean step: T3 `norm_natCast_p_lt_one`

The algebra map is an isometry.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {K : Type*} [NontriviallyNormedField K] [NormedAlgebra ℚ_[p] K]
  [IsUltrametricDist K] [CompleteSpace K]

/-- In a normed `ℚ_p`-algebra `‖p‖ < 1`. -/
theorem norm_natCast_p_lt_one : ‖(p : K)‖ < 1 := by
  have e : (p : K) = algebraMap ℚ_[p] K p := by simp
  rw [e, norm_algebraMap']; exact Padic.norm_p_lt_one

end MathlibExt.ColemanPolylog
