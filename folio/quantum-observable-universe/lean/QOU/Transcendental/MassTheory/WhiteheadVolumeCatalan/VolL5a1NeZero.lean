import QOU.Transcendental.MassTheory.WhiteheadVolumeCatalan.VolL5a1Pos

/-!
# `WhiteheadVolumeCatalan`, step 5 of 7: `vol_L5a1_ne_zero`

Split from `QOU.Transcendental.MassTheory.WhiteheadVolumeCatalan` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadVolumeCatalan.lean`.

Archimedean step: T1 vol_L5a1_ne_zero
-/

namespace QOU.Archimedean.WhiteheadVolume
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.ConstantOffOnePoint

open Real

/-- `Vol(L5a1) ≠ 0`. -/
theorem vol_L5a1_ne_zero : vol_L5a1 ≠ 0 := ne_of_gt vol_L5a1_pos

end QOU.Archimedean.WhiteheadVolume
