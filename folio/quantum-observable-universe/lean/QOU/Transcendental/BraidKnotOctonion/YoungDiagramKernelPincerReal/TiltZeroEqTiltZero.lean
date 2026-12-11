import QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal.KernelValueNonposOfLegs

/-!
# `YoungDiagramKernelPincerReal`, step 10 of 33: `tilt_zero_eq_tiltZero`

Split from `QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `YoungDiagramKernelPincerReal.lean`.

Archimedean step: T1 tilt_zero_eq_tiltZero
-/

namespace QOU.BraidsAndKnots.YoungDiagramKernelPincer
open QOU.BraidsAndKnots.YoungDiagramKernel
open QOU.BraidsAndKnots.YoungDiagramTransposeBridge

/-- Bridge identifying `tilt 0` with the algebraic `tiltZero`. -/
theorem tilt_zero_eq_tiltZero (f : ℕ) : tilt 0 f = tiltZero f :=
  tilt_zero f

end QOU.BraidsAndKnots.YoungDiagramKernelPincer
