import QOU.Transcendental.MassTheory.CrewPartialTheta.RationalTwist.OffMultUnbounded

/-!
# `twist_zero`

A step of `RationalTwist`.

Archimedean step: T2 twist_zero
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open QOU.MassTheory.McSpiritRolenModularResurgence (HasGerm)
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

theorem twist_zero (h : EvenPeriodic N g) (r : ℚ) : twist g r 0 = 0 := by simp [twist, h.zero]

end MathlibExt.PartialTheta
