/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.ConvLogCoeff
import QOU.Transcendental.MathlibExt.ColemanPolylog.HasSumLogCoeff

/-!
# The logarithm on the disc of one

Archimedean step: T3 `IsLogBranch.rig`

This is the series in the definition of a branch.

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
/-- The function `log (1 + x)` is rigid on the open unit disc. -/
theorem IsLogBranch.rig (hl : IsLogBranch log) : Rig 1 fun x => log (1 + x) :=
  ⟨_, conv_logCoeff p, fun x hx => hasSum_logCoeff (hl.series x hx)⟩

end MathlibExt.ColemanPolylog
