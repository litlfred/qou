import QOU.Transcendental.BraidKnotOctonion.BringTrilogImaginaryTateRational
import QOU.Transcendental.BraidKnotOctonion.CyclotomicTrilogImaginaryReal

/-!
# Im Li₃(ζ₅) = 4π³/125 as the sum of its sine series

`prop:bring-trilog-imaginary-tate-rational` says that the sine series
`∑_{m ≥ 1} sin(2πm/5)/m³`, which is `Im Li₃(ζ₅)`, sums to `4π³/125`. The sibling module
`BringTrilogImaginaryTateRational` proves only the arithmetic `imLi3ZetaPredictedReal 5 =
4π³/125`; this module joins it to the series through the cyclotomic Theorem A
(`imLi3_zeta_hasSum`).

Archimedean step: T2 im_li3_zeta5_hasSum   integer-index tower summed at a point
-/

namespace QOU.BraidKnot.BringTrilogImaginaryTateRational

open Polylogarithm

/-- **`Im Li₃(ζ₅) = 4π³/125` as a series.**  The sine series `∑ sin(2πm/5)/m³` has sum
    `imLi3Zeta5Value = 4π³/125`. -/
theorem im_li3_zeta5_hasSum :
    HasSum (fun m : ℕ => 1 / (m : ℝ) ^ 3 * Real.sin (2 * Real.pi * m / (5 : ℕ)))
      imLi3Zeta5Value := by
  have h := QOU.BraidKnot.CyclotomicTrilogImaginary.imLi3_zeta_hasSum 5 (by norm_num)
  rw [← im_li3_zeta5_closed_form]
  simpa [imLi3ZetaPredictedReal] using h

end QOU.BraidKnot.BringTrilogImaginaryTateRational
