import QOU.Transcendental.MassTheory.CrewPartialTheta.RationalTwist.EvenPeriodicTwist

/-!
# `qCoeff_twist`

A step of `RationalTwist`.

Archimedean step: T2 qCoeff_twist
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open QOU.MassTheory.McSpiritRolenModularResurgence (HasGerm)
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

theorem qCoeff_twist (h : EvenPeriodic N g) (r : ℚ) : QCoeff (sq (PartialTheta.twist g r)) := by
  obtain ⟨C, hC, hb⟩ := h.bound
  exact qCoeff_sq hC (fun n => (twist_norm g r n).trans_le (hb n))
      (by simp [PartialTheta.twist, h.zero])

end MathlibExt.PartialTheta
