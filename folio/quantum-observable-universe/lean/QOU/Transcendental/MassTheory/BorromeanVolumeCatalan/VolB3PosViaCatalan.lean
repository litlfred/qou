import QOU.Transcendental.MassTheory.BorromeanVolumeCatalan.GeomLeadingEq8GOverHbarQSq

/-!
# `BorromeanVolumeCatalan`, step 6 of 7: `vol_B3_pos_via_catalan`

Split from `QOU.Transcendental.MassTheory.BorromeanVolumeCatalan` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BorromeanVolumeCatalan.lean`.

Archimedean step: T1 vol_B3_pos_via_catalan
-/

namespace QOU.Archimedean
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.ConstantOffOnePoint

open Real

/-- `vol_B3 > 0` via the Catalan identity (alternative proof using §1
    positivity of `catalan_G`). -/
theorem vol_B3_pos_via_catalan : vol_B3 > 0 := by
  rw [vol_B3_eq_8_catalan]
  have : catalan_G > 0 := catalan_G_pos
  linarith

end QOU.Archimedean
