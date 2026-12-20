import QOU.Transcendental.BraidKnotOctonion.L6a4VolumeMaximum.LineZero

/-!
# `L6a4VolumeMaximum`, step 2 of 11: `line_one`

Split from `QOU.Transcendental.BraidKnotOctonion.L6a4VolumeMaximum` so that each module carries one archimedean step.
The file's overview is in `L6a4VolumeMaximum.lean`. Statement and proof unchanged.

Archimedean step: T3 line_one
-/

namespace QOU.Knot.L6a4VolumeMaximum
open Real Set QOU.Knot.Rivin QOU.Knot.L6a4AngleStructure

/-- The segment ends at `x`. Bridge (definitional): `line`/`vol` are
`QOU.Core.L6a4SegmentLine.segLine Lob π`/`segVol Lob π` by unfolding, so this is the Core
`ring` identity `segLine_one`, which holds for any function in place of `Lob`. -/
theorem line_one (p x : Pt) : line p x 1 = vol x :=
  QOU.Core.L6a4SegmentLine.segLine_one BlochWignerLobachevsky.Lob π p x

end QOU.Knot.L6a4VolumeMaximum
