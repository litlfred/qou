import QOU.Transcendental.MassTheory.WhiteheadVolumeCatalan.VolL5a1EqEightLobachevsky

/-!
# `WhiteheadVolumeCatalan`, step 4 of 7: `vol_L5a1_pos`

Split from `QOU.Transcendental.MassTheory.WhiteheadVolumeCatalan` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadVolumeCatalan.lean`.

Archimedean step: T1 vol_L5a1_pos
-/

namespace QOU.Archimedean.WhiteheadVolume
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.ConstantOffOnePoint

open Real

/-- `Vol(L5a1) > 0`. -/
theorem vol_L5a1_pos : vol_L5a1 > 0 := by
  rw [vol_L5a1_eq_4_catalan]
  have := catalan_G_pos; linarith

end QOU.Archimedean.WhiteheadVolume
