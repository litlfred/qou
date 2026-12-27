import QOU.Transcendental.MassTheory.CrewPartialTheta.LimitAtZero.TendstoRayZero

/-!
# Resurgence of partial theta series: the limit of the partial theta series at 0: `abs_sub_comm_sin`

A step of `LimitAtZero`.

Archimedean step: T2 abs_sub_comm_sin
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open QOU.MassTheory.McSpiritRolenModularResurgence (HasGerm)
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

theorem abs_sub_comm_sin (a b : ℝ) : |Real.sin (a - b)| = |Real.sin (b - a)| := by
  rw [← neg_sub b a, Real.sin_neg, abs_neg]

end MathlibExt.PartialTheta
