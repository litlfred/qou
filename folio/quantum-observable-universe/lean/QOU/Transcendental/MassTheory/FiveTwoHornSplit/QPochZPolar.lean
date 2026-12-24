import QOU.Transcendental.MassTheory.FiveTwoHornSplit.HornFactor

/-!
# `FiveTwoHornSplit`, step 6 of 20: `qPochZ_polar`

Split from `QOU.Transcendental.MassTheory.FiveTwoHornSplit` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoHornSplit.lean`.

Archimedean step: T1 qPochZ_polar
-/

namespace QOU.Knot.FiveTwoHorn

open Real QOU.Archimedean QOU.Knot.FigureEightVolume
open _root_.BlochWignerLobachevsky

theorem qPochZ_polar (N n : ℕ) : qPochZ N n = hornPhase N n * (sinProd N n : ℂ) := by
  have h := QOU.Core.FiveTwoHornGeneric.qPochG_polar Complex.I (hornUnit N)
    (fun j => ((2 * Real.sin ((j : ℝ) * π / N) : ℝ) : ℂ)) (hornFactor N) n
  have e1 : qPochZ N n = QOU.Core.FiveTwoHornGeneric.qPochG (hornUnit N) n := by
    unfold qPochZ QOU.Core.FiveTwoHornGeneric.qPochG; rw [zetaN_eq]
  have e2 : (sinProd N n : ℂ)
      = QOU.Core.FiveTwoHornGeneric.sp (fun j => ((2 * Real.sin ((j : ℝ) * π / N) : ℝ) : ℂ)) n := by
    unfold sinProd QOU.Core.FiveTwoHornGeneric.sp; push_cast; rfl
  rw [e1, e2, h]; rfl

end QOU.Knot.FiveTwoHorn
