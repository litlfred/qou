import QOU.Transcendental.MassTheory.FiveTwoHornSplit.QPochZPolar

/-!
# `FiveTwoHornSplit`, step 7 of 20: `norm_hornPhase`

Split from `QOU.Transcendental.MassTheory.FiveTwoHornSplit` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoHornSplit.lean`.

Archimedean step: T1 norm_hornPhase
-/

namespace QOU.Knot.FiveTwoHorn

open Real QOU.Archimedean QOU.Knot.FigureEightVolume
open _root_.BlochWignerLobachevsky

theorem norm_hornPhase (N n : ℕ) : ‖hornPhase N n‖ = 1 := by
  simp [hornPhase, norm_hornUnit]

end QOU.Knot.FiveTwoHorn
