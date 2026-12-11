import QOU.Transcendental.MassTheory.FiveTwoHornSplit.SinProdPos

/-!
# `FiveTwoHornSplit`, step 9 of 20: `norm_qPochZ`

Split from `QOU.Transcendental.MassTheory.FiveTwoHornSplit` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoHornSplit.lean`.

Archimedean step: T3 norm_qPochZ
-/

namespace QOU.Knot.FiveTwoHorn

open Real QOU.Archimedean QOU.Knot.FigureEightVolume
open _root_.BlochWignerLobachevsky

theorem norm_qPochZ {N n : ℕ} (hn : n < N) : ‖qPochZ N n‖ = sinProd N n := by
  rw [qPochZ_polar, norm_mul, norm_hornPhase, one_mul, Complex.norm_real,
    Real.norm_eq_abs, abs_of_pos (sinProd_pos hn)]

end QOU.Knot.FiveTwoHorn
