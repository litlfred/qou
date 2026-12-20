import QOU.Transcendental.BraidKnotOctonion.L6a4VolumeMaximum.LogTwoSinQuarter

/-!
# `L6a4VolumeMaximum`, step 8 of 11: `log_two_sin_half`

Split from `QOU.Transcendental.BraidKnotOctonion.L6a4VolumeMaximum` so that each module carries one archimedean step.
The file's overview is in `L6a4VolumeMaximum.lean`. Statement and proof unchanged.

Archimedean step: T3 log_two_sin_half
-/

namespace QOU.Knot.L6a4VolumeMaximum
open Real Set QOU.Knot.Rivin QOU.Knot.L6a4AngleStructure

theorem log_two_sin_half : Real.log (2 * Real.sin (π * (1 / 2))) = Real.log 2 := by
  rw [show π * (1 / 2) = π / 2 by ring, Real.sin_pi_div_two, mul_one]

end QOU.Knot.L6a4VolumeMaximum
