import QOU.Transcendental.MassTheory.FiveTwoInnerMirror.OneLeNormSProd

/-!
# `FiveTwoInnerMirror`, step 5 of 9: `sProd_ne_zero`

Split from `QOU.Transcendental.MassTheory.FiveTwoInnerMirror` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoInnerMirror.lean`.

Archimedean step: T3 sProd_ne_zero
-/

namespace QOU.Knot.FiveTwoHorn
open Real QOU.Archimedean QOU.Knot.FigureEightVolume

theorem sProd_ne_zero {N j : ℕ} (hN : N ≠ 0) (hj : 2 * j ≤ N + 2) : sProd N j ≠ 0 := by
  have := one_le_norm_sProd hN j hj; intro h; rw [h, norm_zero] at this; linarith

end QOU.Knot.FiveTwoHorn
