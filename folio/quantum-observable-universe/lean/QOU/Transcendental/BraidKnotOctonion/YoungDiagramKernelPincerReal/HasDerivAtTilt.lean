import QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal.HasDerivAtListSum

/-!
# `YoungDiagramKernelPincerReal`, step 17 of 33: `hasDerivAt_tilt`

Split from `QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `YoungDiagramKernelPincerReal.lean`.

Archimedean step: T3 hasDerivAt_tilt
-/

namespace QOU.BraidsAndKnots.YoungDiagramKernelPincer
open QOU.BraidsAndKnots.YoungDiagramKernel
open QOU.BraidsAndKnots.YoungDiagramTransposeBridge

/-- The tilted weight is differentiable in `θ` with logarithmic derivative `ln f`:
`(d/dθ) f^{2+θ} = f^{2+θ}·ln f`. -/
theorem hasDerivAt_tilt (f : ℕ) (θ₀ : ℝ) :
    HasDerivAt (fun θ => tilt θ f) (tilt θ₀ f * Real.log f) θ₀ := by
  unfold tilt
  have h1 : HasDerivAt (fun θ : ℝ => θ * Real.log f) (Real.log f) θ₀ := by
    simpa using (hasDerivAt_id θ₀).mul_const (Real.log f)
  have h2 := h1.exp
  have h3 := h2.const_mul ((f : ℝ) ^ 2)
  convert h3 using 1
  ring

end QOU.BraidsAndKnots.YoungDiagramKernelPincer
