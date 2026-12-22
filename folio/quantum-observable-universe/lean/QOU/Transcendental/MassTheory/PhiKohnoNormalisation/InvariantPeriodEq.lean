import QOU.Transcendental.MassTheory.PhiKohnoNormalisation
import Mathlib.MeasureTheory.Integral.CircleIntegral
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import QOU.Transcendental.FormalGroups.GmPeriod
import QOU.Transcendental.FormalGroups.GmPeriod.InvEightPiEq
import QOU.GaussManin.TateCurveCusp
import QOU.Core.LegendreNodalFibre
import QOU.Core.PeriodPhaseAlgebra

/-!
# `PhiKohnoNormalisation`, step 2 of 2: `invariantPeriod_eq`

Split from `QOU.Transcendental.MassTheory.PhiKohnoNormalisation` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `PhiKohnoNormalisation.lean`, which holds step 1.

Archimedean step: T2 invariantPeriod_eq
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace PhiKohnoNormalisation
section Analysis
open Complex Real
open QOU.Transcendental.FormalGroups.GmPeriod

/-- **`∮ dx/(2y) = πi/ε`**: half the `dx/y` period. -/
theorem invariantPeriod_eq (ε : ℂ) (hε : ε ≠ 0) : invariantPeriod ε = π * I / ε := by
  have hc : invariantPeriod ε = ∮ z in C(0, 1 / 2), (1 / 2 : ℂ) *
      (legendreXDerivC z / legendreYC ε z) := by
    apply circleIntegral.integral_congr (by norm_num)
    intro z _
    simp only
    ring
  rw [hc, circleIntegral.integral_const_mul]
  change (1 / 2 : ℂ) * legendrePeriod ε = _
  rw [legendrePeriod_eq ε hε]; ring

end Analysis
end PhiKohnoNormalisation
end QOU.Archimedean
