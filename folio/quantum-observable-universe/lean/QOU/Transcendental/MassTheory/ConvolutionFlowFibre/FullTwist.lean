import QOU.Transcendental.MassTheory.ConvolutionFlowFibre.HalfTwistAdd

/-!
# `ConvolutionFlowFibre`, step 3 of 7: `fullTwist`

Split from `QOU.Transcendental.MassTheory.ConvolutionFlowFibre` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ConvolutionFlowFibre.lean`.

Archimedean step: T1 fullTwist
-/

namespace QOU.MassTheory.ConvolutionFlowFibre

open Complex Real

/-- **Two half twists are a full turn.** -/
theorem fullTwist (r : ℂ) : halfTwist 2 r = r := by
  rw [show (2 : ℝ) = 1 + 1 by norm_num, halfTwist_add, halfTwist_one, halfTwist_one, neg_neg]

end QOU.MassTheory.ConvolutionFlowFibre
