/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.Defs

/-!
# The logarithm of one

Archimedean step: T3 `IsLogBranch.one`

Multiplicativity.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {K : Type*} [NontriviallyNormedField K] [NormedAlgebra ℚ_[p] K]
  [IsUltrametricDist K] [CompleteSpace K] {log : K → K}

/-- A branch of the logarithm vanishes at `1`. -/
theorem IsLogBranch.one (hl : IsLogBranch log) : log 1 = 0 := by
  have := hl.mul 1 1 one_ne_zero one_ne_zero
  simpa using this

end MathlibExt.ColemanPolylog
