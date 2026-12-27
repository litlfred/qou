import QOU.Transcendental.MassTheory.CrewPartialTheta.ThetaDual.EvenPeriodicQCoeff

/-!
# Resurgence of partial theta series: decay of the theta series on rays: `EvenPeriodic.qCoeff_four`

A step of `ThetaDual`.

Archimedean step: T2 EvenPeriodic.qCoeff_four
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

theorem EvenPeriodic.qCoeff_four (h : EvenPeriodic N g) : QCoeff (sq (four N g)) := by
  obtain ⟨C, hC, hb⟩ := four_bound N g; exact qCoeff_sq hC hb h.four_zero

end MathlibExt.PartialTheta
