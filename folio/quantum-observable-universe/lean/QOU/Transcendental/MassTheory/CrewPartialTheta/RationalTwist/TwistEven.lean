import QOU.Transcendental.MassTheory.CrewPartialTheta.RationalTwist.TwistNorm

/-!
# `twist_even`

A step of `RationalTwist`.

Archimedean step: T2 twist_even
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open QOU.MassTheory.McSpiritRolenModularResurgence (HasGerm)
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

theorem twist_even (h : ∀ n, g (-n) = g n) (r : ℚ) (n : ℤ) : twist g r (-n) = twist g r n := by
  rw [twist, twist, h]; push_cast; rw [neg_sq]

end MathlibExt.PartialTheta
