import QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal.HasDerivAtTilt

/-!
# `YoungDiagramKernelPincerReal`, step 18 of 33: `hasDerivAt_tiltNorm_zero`

Split from `QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `YoungDiagramKernelPincerReal.lean`.

Archimedean step: T3 hasDerivAt_tiltNorm_zero
-/

namespace QOU.BraidsAndKnots.YoungDiagramKernelPincer
open QOU.BraidsAndKnots.YoungDiagramKernel
open QOU.BraidsAndKnots.YoungDiagramTransposeBridge

/-- The tilted partition function differentiates term by term:
`Z′(0) = Σ f²·ln f` (the `lnDimMoment` numerator). -/
theorem hasDerivAt_tiltNorm_zero (k : ℕ) :
    HasDerivAt (fun θ => tiltNorm k θ)
      (((partsOf k).map (fun l => tilt 0 (sytDim l) * Real.log (sytDim l))).sum) 0 := by
  unfold tiltNorm
  exact hasDerivAt_list_sum (partsOf k) _ _ 0 fun l _ => hasDerivAt_tilt (sytDim l) 0

end QOU.BraidsAndKnots.YoungDiagramKernelPincer
