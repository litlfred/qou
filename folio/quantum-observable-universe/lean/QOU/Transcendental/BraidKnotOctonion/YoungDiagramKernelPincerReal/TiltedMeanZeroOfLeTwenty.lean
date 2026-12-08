import QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal.TiltedMeanZeroOfSecondMomentKernelEqZero

/-!
# `YoungDiagramKernelPincerReal`, step 8 of 33: `tiltedMean_zero_of_le_twenty`

Split from `QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `YoungDiagramKernelPincerReal.lean`.

Archimedean step: T3 tiltedMean_zero_of_le_twenty
-/

namespace QOU.BraidsAndKnots.YoungDiagramKernelPincer
open QOU.BraidsAndKnots.YoungDiagramKernel
open QOU.BraidsAndKnots.YoungDiagramTransposeBridge

/-- **`mean_zero` is discharged for `3 ≤ k ≤ 20`** — not assumed. On this range the pincer's
premise set reduces to the two genuinely open legs. -/
theorem tiltedMean_zero_of_le_twenty (k : ℕ) (hk : 3 ≤ k) (hk' : k ≤ 20) :
    tiltedMean k 0 = 0 :=
  tiltedMean_zero_of_secondMomentKernel_eq_zero k
    (YoungDiagramKernel.secondMomentKernel_eq_zero_of_le_twenty k hk hk')

end QOU.BraidsAndKnots.YoungDiagramKernelPincer
