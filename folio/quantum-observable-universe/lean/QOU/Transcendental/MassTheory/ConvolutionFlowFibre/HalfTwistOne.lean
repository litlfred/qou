import Mathlib.Analysis.SpecialFunctions.Complex.Arg
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import QOU.Core.ConvolutionFlowFibre

/-!
# `ConvolutionFlowFibre`, step 1 of 7: `halfTwist_one`

Split from `QOU.Transcendental.MassTheory.ConvolutionFlowFibre` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ConvolutionFlowFibre.lean`.

Archimedean step: T1 halfTwist_one
-/

namespace QOU.MassTheory.ConvolutionFlowFibre

open Complex Real

/-- The half twist at time `t`: rotate the relative coordinate by `π t`. -/
noncomputable def halfTwist (t : ℝ) (r : ℂ) : ℂ := r * exp (↑(π * t) * I)

/-- **One half twist exchanges**: `r ↦ −r`. -/
theorem halfTwist_one (r : ℂ) : halfTwist 1 r = -r := by
  unfold halfTwist
  rw [mul_one, exp_pi_mul_I]; ring

end QOU.MassTheory.ConvolutionFlowFibre
