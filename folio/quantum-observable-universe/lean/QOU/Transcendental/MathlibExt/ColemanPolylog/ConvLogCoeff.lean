/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.ConvPoly

/-!
# Convergence of the logarithm series

Archimedean step: T3 `conv_logCoeff`

They have the norms of the coefficients `1 / j`.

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
/-- The coefficients of `log (1 + x)` converge below radius `1`. -/
theorem conv_logCoeff : Conv 1 (logCoeff K) := by
  intro s h0 hs
  obtain ⟨C, hC⟩ := conv_poly (K := K) p 1 s h0 hs
  refine ⟨C, fun j => ?_⟩
  have := hC j
  by_cases h : j = 0
  · simpa [logCoeff, h] using this
  · simpa [logCoeff, h] using this

end MathlibExt.ColemanPolylog
