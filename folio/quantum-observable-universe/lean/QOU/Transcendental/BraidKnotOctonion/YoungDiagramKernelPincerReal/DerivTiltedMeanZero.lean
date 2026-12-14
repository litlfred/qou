import QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal.HasDerivAtTiltedMeanZero

/-!
# `YoungDiagramKernelPincerReal`, step 21 of 33: `deriv_tiltedMean_zero`

Split from `QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `YoungDiagramKernelPincerReal.lean`.

Archimedean step: T3 deriv_tiltedMean_zero
-/

namespace QOU.BraidsAndKnots.YoungDiagramKernelPincer
open QOU.BraidsAndKnots.YoungDiagramKernel
open QOU.BraidsAndKnots.YoungDiagramTransposeBridge

/-- The `deriv`-form restatement: `deriv (g k) 0 = Cov₂(ln f, ω₃)`. -/
theorem deriv_tiltedMean_zero (k : ℕ) (hk : 1 ≤ k) :
    deriv (tiltedMean k) 0 = covLnF k :=
  (hasDerivAt_tiltedMean_zero k hk).deriv

end QOU.BraidsAndKnots.YoungDiagramKernelPincer
