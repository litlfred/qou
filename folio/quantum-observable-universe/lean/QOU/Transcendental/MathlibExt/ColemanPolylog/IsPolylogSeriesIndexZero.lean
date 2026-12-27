/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.Defs
import QOU.Transcendental.MathlibExt.ColemanPolylog.NonarchimedeanRing

/-!
# The polylogarithm series of index zero

Archimedean step: T3 `IsPolylogSeries.index_zero`

The geometric series.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {K : Type*} [NontriviallyNormedField K] [NormedAlgebra ℚ_[p] K]
  [IsUltrametricDist K] [CompleteSpace K]

/-- On the open unit disc `S 0 z = z / (1 - z)`. -/
theorem IsPolylogSeries.index_zero {S : ℕ → K → K} (hS₀ : IsPolylogSeries S) {z : K}
    (hz : ‖z‖ < 1) : S 0 z = z * (1 - z)⁻¹ := by
  refine (hS₀ 0 z hz).unique ?_
  rw [← hasSum_nat_add_iff' 1]
  simp only [range_one, sum_singleton, if_pos, zero_mul, sub_zero]
  convert (hasSum_geometric_of_norm_lt_one hz).mul_left z using 1
  funext j
  simp [pow_succ, mul_comm]

end MathlibExt.ColemanPolylog
