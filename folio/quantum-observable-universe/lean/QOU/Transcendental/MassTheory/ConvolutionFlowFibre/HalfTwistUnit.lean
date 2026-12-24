import QOU.Transcendental.MassTheory.ConvolutionFlowFibre.FullTwist

/-!
# `ConvolutionFlowFibre`, step 4 of 7: `halfTwist_unit`

Split from `QOU.Transcendental.MassTheory.ConvolutionFlowFibre` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ConvolutionFlowFibre.lean`.

Archimedean step: T1 halfTwist_unit
-/

namespace QOU.MassTheory.ConvolutionFlowFibre

open Complex Real

/-- **On the direction, the half twist is the fibre flow `θ ↦ θ + πt`.** -/
theorem halfTwist_unit (θ t : ℝ) :
    halfTwist t (exp (↑θ * I)) = exp (↑(θ + π * t) * I) := by
  unfold halfTwist
  rw [← Complex.exp_add]
  congr 1
  push_cast; ring

end QOU.MassTheory.ConvolutionFlowFibre
