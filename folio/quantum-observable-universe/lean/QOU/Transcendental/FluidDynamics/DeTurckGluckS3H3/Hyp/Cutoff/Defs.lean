import Mathlib.Analysis.SpecialFunctions.SmoothTransition
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Integrable

/-!
# Cutoff functions at the identity of hyperbolic space: definitions

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Cutoff`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

/-- The cutoff as a function of `cosh d`. -/
noncomputable def cu (n : ℕ) (c : ℝ) : ℝ := smoothTransition (((n : ℝ) + 1) * (c - 1) - 1)

/-- Its derivative. -/
noncomputable def cu' (n : ℕ) (c : ℝ) : ℝ := ((n : ℝ) + 1) * deriv smoothTransition (((n : ℝ) + 1) * (c - 1) - 1)

/-- The flux of the gradient of the fundamental solution. -/
noncomputable def flux (x : H3) : ℝ := 1 / (4 * π) * (kq (ch x) * (ch x ^ 2 - 1))

end QOU.FluidDynamics.H3
