import QOU.Transcendental.MassTheory.CrewPartialTheta.RationalTwist.TwistPer

/-!
# `EvenPeriodic.twist`

A step of `RationalTwist`.

Archimedean step: T2 EvenPeriodic.twist
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open QOU.MassTheory.McSpiritRolenModularResurgence (HasGerm)
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

theorem EvenPeriodic.twist (h : EvenPeriodic N g) (r : ℚ)
    (h0 : ∑ m ∈ Finset.range (N * r.den), twist g r m = 0) :
    EvenPeriodic (N * r.den) (twist g r) where
  pos := Nat.mul_pos h.pos r.den_pos
  per := twist_per h.per r
  even := twist_even h.even r
  zero := by simp [PartialTheta.twist, h.zero]
  mean := h0

end MathlibExt.PartialTheta
