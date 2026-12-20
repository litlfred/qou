import QOU.Transcendental.BraidKnotOctonion.L6a4VolumeMaximum

/-!
# `L6a4VolumeMaximum`, step 1 of 11: `line_zero`

Split from `QOU.Transcendental.BraidKnotOctonion.L6a4VolumeMaximum` so that each module carries one archimedean step.
The file's overview is in `L6a4VolumeMaximum.lean`. Statement and proof unchanged.

Archimedean step: T3 line_zero
-/

namespace QOU.Knot.L6a4VolumeMaximum
open Real Set QOU.Knot.Rivin QOU.Knot.L6a4AngleStructure

theorem line_zero (p x : Pt) : line p x 0 = vol p := by
  simp [line, lineTerm, tetVolLine, vol, tetTerm]

end QOU.Knot.L6a4VolumeMaximum
