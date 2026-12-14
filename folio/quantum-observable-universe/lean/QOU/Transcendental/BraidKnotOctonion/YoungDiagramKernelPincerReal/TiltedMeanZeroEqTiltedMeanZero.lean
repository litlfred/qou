import QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal.TiltOmegaZeroEqTiltOmegaZero

/-!
# `YoungDiagramKernelPincerReal`, step 13 of 33: `tiltedMean_zero_eq_tiltedMeanZero`

Split from `QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `YoungDiagramKernelPincerReal.lean`.

Archimedean step: T1 tiltedMean_zero_eq_tiltedMeanZero
-/

namespace QOU.BraidsAndKnots.YoungDiagramKernelPincer
open QOU.BraidsAndKnots.YoungDiagramKernel
open QOU.BraidsAndKnots.YoungDiagramTransposeBridge

/-- Bridge identifying `tiltedMean k 0` with `tiltedMeanZero k`. -/
theorem tiltedMean_zero_eq_tiltedMeanZero (k : ℕ) : tiltedMean k 0 = tiltedMeanZero k := by
  unfold tiltedMean tiltedMeanZero
  rw [tiltOmega_zero_eq_tiltOmegaZero, tiltNorm_zero_eq_tiltNormZero]

end QOU.BraidsAndKnots.YoungDiagramKernelPincer
