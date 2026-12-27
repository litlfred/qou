/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.NormPowSubPowLt

/-!
# The `p`-th power map on the disc of one

Archimedean step: T3 `norm_pow_sub_one_lt`

Powers respect residue classes.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {K : Type*} [NontriviallyNormedField K] [NormedAlgebra ℚ_[p] K]
  [IsUltrametricDist K] [CompleteSpace K] {log : K → K}

/-- If `‖x‖ < 1`, then `‖(1 + x)^n - 1‖ < 1`. -/
theorem norm_pow_sub_one_lt {x : K} (hx : ‖x‖ < 1) (n : ℕ) : ‖(1 + x) ^ n - 1‖ < 1 := by
  have h2 : ‖1 + x‖ ≤ 1 :=
    (IsUltrametricDist.norm_add_le_max _ _).trans (max_le (by simp) hx.le)
  simpa using norm_pow_sub_pow_lt (a := 1 + x) (b := 1) h2 (by simp) (by simpa using hx) n

end MathlibExt.ColemanPolylog
