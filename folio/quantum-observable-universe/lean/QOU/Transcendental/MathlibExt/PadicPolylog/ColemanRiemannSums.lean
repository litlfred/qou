/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.PadicPolylog.ColemanFormula
import QOU.Transcendental.MathlibExt.PadicPolylog.HasMomentRiemann

/-!
# The Riemann sums of Coleman's formula

Archimedean step: T3 `IsColemanPolylog.norm_sub_riemann_le`

-- Ref: [besser2000] library/arxiv-math-0006051v1, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.PadicPolylog

open Finset PadicInt fwdDiff Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {R : Type*} [NormedCommRing R] [NormOneClass R]
  [NormedAlgebra ℚ_[p] R]
variable [IsUltrametricDist R] [CompleteSpace R]

/-- The Riemann sums of Coleman's integral. -/
theorem IsColemanPolylog.norm_sub_riemann_le {n : ℕ} {Li : R → R} (hLi : IsColemanPolylog p n Li)
    {z u : R} (hz : ‖z‖ ≤ 1) (hu : ‖u‖ ≤ 1) (h : u * (1 - z) = 1) (m : ℕ) :
    ‖(1 - z ^ p ^ m) * (Li z - algebraMap ℚ_[p] R ((p : ℚ_[p]) ^ n)⁻¹ * Li (z ^ p)) -
      ∑ a ∈ range (p ^ m), coeff p R (invPow p n a) * z ^ a‖ ≤ (p : ℝ) ^ (-m : ℤ) := by
  exact ((hLi.hasMoment hz hu h).norm_sub_riemann_le hz hu h _).trans
    (norm_translate_invPow_sub_le n m)

end MathlibExt.PadicPolylog
