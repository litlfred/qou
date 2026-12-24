import QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal.TiltNormZeroEqTiltNormZero

/-!
# `YoungDiagramKernelPincerReal`, step 12 of 33: `tiltOmega_zero_eq_tiltOmegaZero`

Split from `QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `YoungDiagramKernelPincerReal.lean`.

Archimedean step: T1 tiltOmega_zero_eq_tiltOmegaZero
-/

namespace QOU.BraidsAndKnots.YoungDiagramKernelPincer
open QOU.BraidsAndKnots.YoungDiagramKernel
open QOU.BraidsAndKnots.YoungDiagramTransposeBridge

/-- Bridge identifying `tiltOmega k 0` with `tiltOmegaZero k`. -/
theorem tiltOmega_zero_eq_tiltOmegaZero (k : ℕ) : tiltOmega k 0 = tiltOmegaZero k := by
  unfold tiltOmega tiltOmegaZero
  refine congrArg List.sum (List.map_congr_left fun l _ => by rw [tilt_zero_eq_tiltZero])

end QOU.BraidsAndKnots.YoungDiagramKernelPincer
