import QOU.Transcendental.Observations.PeriodWeight

/-!
# Step zero of the weight filtration on periods

Archimedean step: T1 mem_periodStep_zero
-/

namespace QOU.AppendixSurreals.PeriodWeight

open QOU.WeightFiltration

/-- Step `0` consists of the algebraic numbers, so the filtration is not the trivial one. -/
theorem mem_periodStep_zero {x : ℂ} : x ∈ periodStep 0 ↔ IsAlgebraic ℚ x :=
  (inWeight_zero_iff (integralClosure ℚ ℂ) rfl).trans isAlgebraic_iff_isIntegral.symm

end QOU.AppendixSurreals.PeriodWeight
