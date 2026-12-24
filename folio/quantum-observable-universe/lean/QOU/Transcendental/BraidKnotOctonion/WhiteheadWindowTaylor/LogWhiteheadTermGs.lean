import QOU.Transcendental.BraidKnotOctonion.WhiteheadWindowTaylor.GsSucc

/-!
# `WhiteheadWindowTaylor`, step 4 of 16: `log_whiteheadTerm_Gs`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadWindowTaylor` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadWindowTaylor.lean`.

Archimedean step: T3 log_whiteheadTerm_Gs
-/

namespace QOU.Knot.WhiteheadInner
open Real
open QOU.Knot.FigureEightVolume

theorem log_whiteheadTerm_Gs {N n k : ℕ} (h : k + n ≤ N - 1) :
    Real.log (whiteheadTerm N n k) = 2 * (Gs N (k + n) - Gs N k) - Gs N n := by
  rw [log_whiteheadTerm h]; rfl

end QOU.Knot.WhiteheadInner
