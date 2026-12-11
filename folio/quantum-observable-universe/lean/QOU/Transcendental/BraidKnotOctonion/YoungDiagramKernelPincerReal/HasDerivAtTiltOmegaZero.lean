import QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal.HasDerivAtTiltNormZero

/-!
# `YoungDiagramKernelPincerReal`, step 19 of 33: `hasDerivAt_tiltOmega_zero`

Split from `QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `YoungDiagramKernelPincerReal.lean`.

Archimedean step: T3 hasDerivAt_tiltOmega_zero
-/

namespace QOU.BraidsAndKnots.YoungDiagramKernelPincer
open QOU.BraidsAndKnots.YoungDiagramKernel
open QOU.BraidsAndKnots.YoungDiagramTransposeBridge

/-- The tilted `ω₃`-sum differentiates term by term:
`W′(0) = Σ f²·ln f·ω₃` (the `lnDimOmegaMoment` numerator). -/
theorem hasDerivAt_tiltOmega_zero (k : ℕ) :
    HasDerivAt (fun θ => tiltOmega k θ)
      (((partsOf k).map (fun l =>
        tilt 0 (sytDim l) * Real.log (sytDim l) * (omega3 k l : ℝ))).sum) 0 := by
  unfold tiltOmega
  exact hasDerivAt_list_sum (partsOf k) _ _ 0 fun l _ =>
    (hasDerivAt_tilt (sytDim l) 0).mul_const ((omega3 k l : ℝ))

end QOU.BraidsAndKnots.YoungDiagramKernelPincer
