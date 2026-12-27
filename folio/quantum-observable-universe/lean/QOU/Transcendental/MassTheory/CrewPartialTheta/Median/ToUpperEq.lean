import QOU.Transcendental.MassTheory.CrewPartialTheta.Median.HasSumPartialTheta

/-!
# Resurgence of partial theta series: the median sum is the partial theta series: `toUpper_eq`

A step of `Median`.

Archimedean step: T2 toUpper_eq
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open QOU.MassTheory.McSpiritRolenModularResurgence (HasGerm)
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

theorem toUpper_eq (b : ℕ) (x : ℂ) : toUpper b x = ((2 * π * b)⁻¹ : ℝ) * (I * x⁻¹) := by
  rw [toUpper]; push_cast; rw [div_eq_mul_inv, mul_inv]; ring

end MathlibExt.PartialTheta
