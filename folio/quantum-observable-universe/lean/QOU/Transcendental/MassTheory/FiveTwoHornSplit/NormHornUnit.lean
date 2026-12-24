import QOU.Transcendental.MassTheory.FiveTwoHornSplit.HornUnitNeZero

/-!
# `FiveTwoHornSplit`, step 3 of 20: `norm_hornUnit`

Split from `QOU.Transcendental.MassTheory.FiveTwoHornSplit` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoHornSplit.lean`.

Archimedean step: T1 norm_hornUnit
-/

namespace QOU.Knot.FiveTwoHorn

open Real QOU.Archimedean QOU.Knot.FigureEightVolume
open _root_.BlochWignerLobachevsky

theorem norm_hornUnit (N : ℕ) : ‖hornUnit N‖ = 1 := Complex.norm_exp_ofReal_mul_I _

end QOU.Knot.FiveTwoHorn
