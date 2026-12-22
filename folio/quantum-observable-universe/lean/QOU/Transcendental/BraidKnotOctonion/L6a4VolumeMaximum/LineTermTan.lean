import QOU.Transcendental.BraidKnotOctonion.L6a4VolumeMaximum.LineTermSum

/-!
# `L6a4VolumeMaximum`, step 4 of 11: `lineTerm_tan`

Split from `QOU.Transcendental.BraidKnotOctonion.L6a4VolumeMaximum` so that each module carries one archimedean step.
The file's overview is in `L6a4VolumeMaximum.lean`. Statement and proof unchanged.

Archimedean step: T3 lineTerm_tan
-/

namespace QOU.Knot.L6a4VolumeMaximum
open Real Set QOU.Knot.Rivin QOU.Knot.L6a4AngleStructure

theorem lineTerm_tan {p x : Pt} (hp : GA p) (hx : GA x) (t : Fin 8) :
    π * (x (3 * t.val) - p (3 * t.val)) + π * (x (3 * t.val + 1) - p (3 * t.val + 1))
      + π * (x (3 * t.val + 2) - p (3 * t.val + 2)) = 0 := by
  have h1 := tet_sum hx t; have h2 := tet_sum hp t
  linear_combination π * h1 - π * h2

end QOU.Knot.L6a4VolumeMaximum
