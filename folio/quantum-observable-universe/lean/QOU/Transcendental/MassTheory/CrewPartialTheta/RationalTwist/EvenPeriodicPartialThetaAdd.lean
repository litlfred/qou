import QOU.Transcendental.MassTheory.CrewPartialTheta.RationalTwist.QCoeffTwist

/-!
# `EvenPeriodic.partialTheta_add`

A step of `RationalTwist`.

Archimedean step: T2 EvenPeriodic.partialTheta_add
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open QOU.MassTheory.McSpiritRolenModularResurgence (HasGerm)
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

/-- Translation by a rational number. -/
theorem EvenPeriodic.partialTheta_add (h : EvenPeriodic N g) (r : ℚ) {w : ℂ} (hw : 0 < w.im) :
    partialTheta g (r + w) = partialTheta (PartialTheta.twist g r) w := by
  have him : 0 < ((r : ℂ) + w).im := by
    rw [add_im, show ((r : ℂ)) = ((r : ℝ) : ℂ) by push_cast; rfl, ofReal_im, zero_add]; exact hw
  refine (hasSum_partialTheta h.qCoeff him).unique
    ((hasSum_partialTheta (PartialTheta.qCoeff_twist h r) hw).congr_fun fun n => ?_)
  rw [PartialTheta.twist, mul_add, exp_add]; push_cast; ring

end MathlibExt.PartialTheta
