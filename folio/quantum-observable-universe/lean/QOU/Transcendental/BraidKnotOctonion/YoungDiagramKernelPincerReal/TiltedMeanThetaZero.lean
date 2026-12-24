import QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal.TiltedMeanZeroEqTiltedMeanZero

/-!
# `YoungDiagramKernelPincerReal`, step 14 of 33: `tiltedMean_theta_zero`

Split from `QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `YoungDiagramKernelPincerReal.lean`.

Archimedean step: T1 tiltedMean_theta_zero
-/

namespace QOU.BraidsAndKnots.YoungDiagramKernelPincer
open QOU.BraidsAndKnots.YoungDiagramKernel
open QOU.BraidsAndKnots.YoungDiagramTransposeBridge

/-- Unconditional `tiltedMean k 0 = 0` at every `k`. -/
theorem tiltedMean_theta_zero (k : ℕ) : tiltedMean k 0 = 0 := by
  rw [tiltedMean_zero_eq_tiltedMeanZero]
  exact QOU.BraidsAndKnots.SecondMomentKernelVanishes.tiltedMean_zero k

end QOU.BraidsAndKnots.YoungDiagramKernelPincer
