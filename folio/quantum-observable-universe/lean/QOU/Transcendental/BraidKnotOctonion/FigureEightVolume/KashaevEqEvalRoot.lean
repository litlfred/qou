import QOU.Transcendental.BraidKnotOctonion.FigureEightVolume.KashaevEqSum

/-!
# `FigureEightVolume`, step 5 of 12: `kashaev_eq_evalRoot`

Split from `QOU.Transcendental.BraidKnotOctonion.FigureEightVolume` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FigureEightVolume.lean`.

Archimedean step: T1 kashaev_eq_evalRoot
-/

namespace QOU.Knot.FigureEightVolume
open Real
section HabiroReading
open Polynomial Complex QCalculus.HabiroSeries

/-- The Habiro value is real and equals `⟨4₁⟩_N`. -/
theorem kashaev_eq_evalRoot {N : ℕ} (hN : N ≠ 0) :
    ((kashaev N : ℝ) : ℂ) =
      evalRoot hN (kashaevRoot N) (aeval_kashaevRoot_cyclotomic hN) (figureEight (R := ℤ)) := by
  rw [kashaev_eq_sum, evalRoot_figureEight_eq_sum hN]

end HabiroReading

end QOU.Knot.FigureEightVolume
