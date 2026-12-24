import QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal.CovLnFNonposIff

/-!
# `YoungDiagramKernelPincerReal`, step 25 of 33: `tilt_nonneg`

Split from `QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `YoungDiagramKernelPincerReal.lean`.

Archimedean step: T3 tilt_nonneg
-/

namespace QOU.BraidsAndKnots.YoungDiagramKernelPincer
open QOU.BraidsAndKnots.YoungDiagramKernel
open QOU.BraidsAndKnots.YoungDiagramTransposeBridge

/-- The tilted weight is nonnegative (with no positivity hypothesis). -/
theorem tilt_nonneg (θ : ℝ) (f : ℕ) : 0 ≤ tilt θ f :=
  mul_nonneg (sq_nonneg _) (Real.exp_pos _).le

end QOU.BraidsAndKnots.YoungDiagramKernelPincer
