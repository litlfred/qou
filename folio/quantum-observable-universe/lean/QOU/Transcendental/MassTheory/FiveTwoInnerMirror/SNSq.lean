import QOU.Transcendental.MassTheory.FiveTwoInnerGronwall
import QOU.Core.FiveTwoGronwallDiscrete
import QOU.Core.GeometricPochhammerSucc

/-!
# `FiveTwoInnerMirror`, step 1 of 9: `sN_sq`

Split from `QOU.Transcendental.MassTheory.FiveTwoInnerMirror` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoInnerMirror.lean`.

Archimedean step: T1 sN_sq
-/

namespace QOU.Knot.FiveTwoHorn
open Real QOU.Archimedean QOU.Knot.FigureEightVolume

/-! ## The mirror half: `s = e^{iπ/N}`, `s² = ζ`, running up from `y = ζ` -/

noncomputable def sN (N : ℕ) : ℂ := Complex.exp (((π / N) : ℝ) * Complex.I)

theorem sN_sq (N : ℕ) : sN N ^ 2 = zetaN N := by
  rw [sN, zetaN, ← Complex.exp_nat_mul]; congr 1; push_cast; ring

end QOU.Knot.FiveTwoHorn
