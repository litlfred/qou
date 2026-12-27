/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.Defs

/-!
# The polylogarithm series at zero

Archimedean step: T3 `IsPolylogSeries.map_zero`

The series has no constant term.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {K : Type*} [NontriviallyNormedField K] [NormedAlgebra ℚ_[p] K]
  [IsUltrametricDist K] [CompleteSpace K]

omit [IsUltrametricDist K] [CompleteSpace K] in
/-- The function `S n` vanishes at `0`. -/
theorem IsPolylogSeries.map_zero {S : ℕ → K → K} (hS₀ : IsPolylogSeries S) (n : ℕ) :
    S n 0 = 0 := by
  refine (hS₀ n 0 (by simp)).unique ?_
  convert hasSum_zero using 1
  funext j
  by_cases h : j = 0 <;> simp [h]

end MathlibExt.ColemanPolylog
