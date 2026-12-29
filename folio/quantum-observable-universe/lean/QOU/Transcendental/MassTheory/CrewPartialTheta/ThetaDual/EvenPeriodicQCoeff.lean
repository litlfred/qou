import QOU.Transcendental.MassTheory.CrewPartialTheta.ThetaDual.QCoeffSq

/-!
# Resurgence of partial theta series: decay of the theta series on rays: `EvenPeriodic.qCoeff`

A step of `ThetaDual`.

Archimedean step: T2 EvenPeriodic.qCoeff
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

theorem EvenPeriodic.qCoeff (h : EvenPeriodic N g) : QCoeff (sq g) := by
  obtain ⟨C, hC, hb⟩ := h.bound; exact qCoeff_sq hC hb h.zero

end MathlibExt.PartialTheta
