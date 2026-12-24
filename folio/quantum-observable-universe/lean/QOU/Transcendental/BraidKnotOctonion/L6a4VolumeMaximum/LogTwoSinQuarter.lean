import QOU.Transcendental.BraidKnotOctonion.L6a4VolumeMaximum.HasDerivAtLine

/-!
# `L6a4VolumeMaximum`, step 7 of 11: `log_two_sin_quarter`

Split from `QOU.Transcendental.BraidKnotOctonion.L6a4VolumeMaximum` so that each module carries one archimedean step.
The file's overview is in `L6a4VolumeMaximum.lean`. Statement and proof unchanged.

Archimedean step: T3 log_two_sin_quarter
-/

namespace QOU.Knot.L6a4VolumeMaximum
open Real Set QOU.Knot.Rivin QOU.Knot.L6a4AngleStructure

theorem log_two_sin_quarter : Real.log (2 * Real.sin (π * (1 / 4))) = Real.log 2 / 2 := by
  rw [show π * (1 / 4) = π / 4 by ring, Real.sin_pi_div_four,
    show 2 * (√2 / 2) = √2 by ring, Real.log_sqrt (by norm_num)]

end QOU.Knot.L6a4VolumeMaximum
