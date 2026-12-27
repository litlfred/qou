/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.ConvPoly
import QOU.Transcendental.MathlibExt.ColemanPolylog.ConvSummable

/-!
# The sums of the polylogarithm series

Archimedean step: T3 `exists_isPolylogSeries`

The series converges there.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {K : Type*} [NontriviallyNormedField K] [NormedAlgebra ℚ_[p] K]
  [IsUltrametricDist K] [CompleteSpace K]

variable (p K) in
include hp in
/-- There are functions `S n` given on the open unit disc by `∑ z^k / k^n`. -/
theorem exists_isPolylogSeries : ∃ S : ℕ → K → K, IsPolylogSeries S :=
  ⟨fun n z => ∑' j : ℕ, (if j = 0 then (0 : K) else ((j : K) ^ n)⁻¹) * z ^ j,
    fun n _ hz => ((conv_poly (K := K) p n).summable hz).hasSum⟩

end MathlibExt.ColemanPolylog
