import QOU.Transcendental.BraidKnotOctonion.FigureEightVolume.FactorNonneg

/-!
# `FigureEightVolume`, step 7 of 12: `kashaevProd_nonneg`

Split from `QOU.Transcendental.BraidKnotOctonion.FigureEightVolume` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FigureEightVolume.lean`.

Archimedean step: T3 kashaevProd_nonneg
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- The Kashaev product is non-negative. -/
theorem kashaevProd_nonneg (N k : ℕ) : 0 ≤ kashaevProd N k :=
  Finset.prod_nonneg (fun _ _ => factor_nonneg _)

end QOU.Knot.FigureEightVolume
