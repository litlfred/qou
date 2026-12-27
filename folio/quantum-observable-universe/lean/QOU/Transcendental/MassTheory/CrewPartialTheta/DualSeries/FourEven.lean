import QOU.Transcendental.MassTheory.CrewPartialTheta.DualSeries.SumCosEqZero

/-!
# Resurgence of partial theta series: the partial theta series and its dual: `four_even`

A step of `DualSeries`.

Archimedean step: T2 four_even
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

theorem four_even (N : ℕ) (g : ℤ → ℂ) (n : ℤ) : four N g (-n) = four N g n := by
  refine Finset.sum_congr rfl fun m _ => ?_
  rw [← cos_neg]; congr 2; push_cast; ring

end MathlibExt.PartialTheta
