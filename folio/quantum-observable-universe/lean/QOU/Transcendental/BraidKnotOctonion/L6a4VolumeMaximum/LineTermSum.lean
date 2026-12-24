import QOU.Transcendental.BraidKnotOctonion.L6a4VolumeMaximum.LineOne

/-!
# `L6a4VolumeMaximum`, step 3 of 11: `lineTerm_sum`

Split from `QOU.Transcendental.BraidKnotOctonion.L6a4VolumeMaximum` so that each module carries one archimedean step.
The file's overview is in `L6a4VolumeMaximum.lean`. Statement and proof unchanged.

Archimedean step: T3 lineTerm_sum
-/

namespace QOU.Knot.L6a4VolumeMaximum
open Real Set QOU.Knot.Rivin QOU.Knot.L6a4AngleStructure

theorem lineTerm_sum {p : Pt} (hp : GA p) (t : Fin 8) :
    π * p (3 * t.val) + π * p (3 * t.val + 1) + π * p (3 * t.val + 2) = π := by
  have := tet_sum hp t; linear_combination π * this

end QOU.Knot.L6a4VolumeMaximum
