import QOU.Transcendental.MassTheory.ConvolutionFlowFibre.HalfTwistOne

/-!
# `ConvolutionFlowFibre`, step 2 of 7: `halfTwist_add`

Split from `QOU.Transcendental.MassTheory.ConvolutionFlowFibre` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ConvolutionFlowFibre.lean`.

Archimedean step: T1 halfTwist_add
-/

namespace QOU.MassTheory.ConvolutionFlowFibre

open Complex Real

/-- **The half twist is a flow.** -/
theorem halfTwist_add (s t : ℝ) (r : ℂ) : halfTwist (s + t) r = halfTwist t (halfTwist s r) := by
  unfold halfTwist
  rw [mul_assoc, ← Complex.exp_add]
  congr 2
  push_cast; ring

end QOU.MassTheory.ConvolutionFlowFibre
