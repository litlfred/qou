import QOU.Transcendental.MassTheory.FiveTwoHornSplit
import QOU.Transcendental.MathlibExt.RootsOfUnityProduct
import QOU.Core.GeometricPochhammerSucc

/-!
# `FiveTwoInnerRecurrence`, step 1 of 6: `zetaN_pow_N`

Split from `QOU.Transcendental.MassTheory.FiveTwoInnerRecurrence` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoInnerRecurrence.lean`.

Archimedean step: T1 zetaN_pow_N
-/

namespace QOU.Knot.FiveTwoHorn
open Real QOU.Archimedean QOU.Knot.FigureEightVolume

theorem zetaN_pow_N {N : ℕ} (hN : N ≠ 0) : zetaN N ^ N = 1 :=
  (Complex.isPrimitiveRoot_exp N hN).pow_eq_one

end QOU.Knot.FiveTwoHorn
