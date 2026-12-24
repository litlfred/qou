import QOU.Transcendental.MassTheory.FiveTwoHornSplit.HornUnitPow

/-!
# `FiveTwoHornSplit`, step 2 of 20: `hornUnit_ne_zero`

Split from `QOU.Transcendental.MassTheory.FiveTwoHornSplit` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoHornSplit.lean`.

Archimedean step: T1 hornUnit_ne_zero
-/

namespace QOU.Knot.FiveTwoHorn

open Real QOU.Archimedean QOU.Knot.FigureEightVolume
open _root_.BlochWignerLobachevsky

theorem hornUnit_ne_zero (N : ℕ) : hornUnit N ≠ 0 := Complex.exp_ne_zero _

end QOU.Knot.FiveTwoHorn
