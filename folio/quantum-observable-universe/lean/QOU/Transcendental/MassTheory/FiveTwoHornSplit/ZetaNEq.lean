import QOU.Transcendental.MassTheory.FiveTwoHornSplit.NormHornUnit

/-!
# `FiveTwoHornSplit`, step 4 of 20: `zetaN_eq`

Split from `QOU.Transcendental.MassTheory.FiveTwoHornSplit` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoHornSplit.lean`.

Archimedean step: T1 zetaN_eq
-/

namespace QOU.Knot.FiveTwoHorn

open Real QOU.Archimedean QOU.Knot.FigureEightVolume
open _root_.BlochWignerLobachevsky

theorem zetaN_eq (N : ℕ) : zetaN N = hornUnit N ^ 4 := by
  rw [hornUnit_pow, zetaN]; congr 1; push_cast; ring

end QOU.Knot.FiveTwoHorn
