import QOU.Transcendental.BraidKnotOctonion.FigureEightVolume.KashaevProdNonneg

/-!
# `FigureEightVolume`, step 8 of 12: `kashaevProd_zero`

Split from `QOU.Transcendental.BraidKnotOctonion.FigureEightVolume` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FigureEightVolume.lean`.

Archimedean step: T1 kashaevProd_zero
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- The empty (k = 0) product is 1. -/
@[simp] theorem kashaevProd_zero (N : ℕ) : kashaevProd N 0 = 1 := by
  simp [kashaevProd]

end QOU.Knot.FigureEightVolume
