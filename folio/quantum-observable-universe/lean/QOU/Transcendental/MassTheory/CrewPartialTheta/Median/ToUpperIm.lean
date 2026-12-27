import QOU.Transcendental.MassTheory.CrewPartialTheta.Median.ToUpperEq

/-!
# Resurgence of partial theta series: the median sum is the partial theta series: `toUpper_im`

A step of `Median`.

Archimedean step: T2 toUpper_im
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open QOU.MassTheory.McSpiritRolenModularResurgence (HasGerm)
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

theorem toUpper_im {b : ℕ} (x : ℂ) : (toUpper b x).im = (2 * π * b)⁻¹ * (x.re / ‖x‖ ^ 2) := by
  rw [toUpper_eq, im_ofReal_mul, I_mul_im, inv_re, normSq_eq_norm_sq]

end MathlibExt.PartialTheta
