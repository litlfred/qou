import QOU.Transcendental.MassTheory.FiveTwoInnerGronwall.PNPow

/-!
# `FiveTwoInnerGronwall`, step 2 of 11: `pN_sq`

Split from `QOU.Transcendental.MassTheory.FiveTwoInnerGronwall` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoInnerGronwall.lean`.

Archimedean step: T1 pN_sq
-/

namespace QOU.Knot.FiveTwoHorn
open Real QOU.Archimedean QOU.Knot.FigureEightVolume

theorem pN_sq (N : ℕ) : pN N ^ 2 = (zetaN N)⁻¹ := by
  rw [pN_pow, zetaN, ← Complex.exp_neg]; congr 1; push_cast; ring

end QOU.Knot.FiveTwoHorn
