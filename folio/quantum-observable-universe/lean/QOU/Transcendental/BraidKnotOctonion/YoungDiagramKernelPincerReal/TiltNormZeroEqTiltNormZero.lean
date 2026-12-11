import QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal.TiltZeroEqTiltZero

/-!
# `YoungDiagramKernelPincerReal`, step 11 of 33: `tiltNorm_zero_eq_tiltNormZero`

Split from `QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `YoungDiagramKernelPincerReal.lean`.

Archimedean step: T1 tiltNorm_zero_eq_tiltNormZero
-/

namespace QOU.BraidsAndKnots.YoungDiagramKernelPincer
open QOU.BraidsAndKnots.YoungDiagramKernel
open QOU.BraidsAndKnots.YoungDiagramTransposeBridge

/-- Bridge identifying `tiltNorm k 0` with `tiltNormZero k`. -/
theorem tiltNorm_zero_eq_tiltNormZero (k : ℕ) : tiltNorm k 0 = tiltNormZero k := by
  unfold tiltNorm tiltNormZero
  refine congrArg List.sum (List.map_congr_left fun l _ => tilt_zero_eq_tiltZero _)

end QOU.BraidsAndKnots.YoungDiagramKernelPincer
