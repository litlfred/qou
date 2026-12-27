/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.HasDerivAtLogSeries
import QOU.Transcendental.MathlibExt.ColemanPolylog.HasSumLogCoeff

/-!
# The derivative of the logarithm near one

Archimedean step: T3 `IsLogBranch.hasDerivAt_one_add`

The derivative of the series.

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
/-- The function `log (1 + x)` has derivative `1 / (1 + x)` for `‖x‖ < 1`. -/
theorem IsLogBranch.hasDerivAt_one_add (hl : IsLogBranch log) {x : K} (hx : ‖x‖ < 1) :
    HasDerivAt (fun x => log (1 + x)) (1 + x)⁻¹ x :=
  hasDerivAt_logSeries p (f := fun x => log (1 + x))
    (fun x hx => hasSum_logCoeff (hl.series x hx)) hx

end MathlibExt.ColemanPolylog
