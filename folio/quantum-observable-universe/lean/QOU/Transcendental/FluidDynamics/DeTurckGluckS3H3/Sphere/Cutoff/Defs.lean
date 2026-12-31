import Mathlib.Analysis.SpecialFunctions.SmoothTransition
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrable

/-!
# Cutoff functions at the identity of the 3-sphere: definitions

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Cutoff`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

/-- The argument of the cutoff. -/
noncomputable def arg (n : ℕ) (z : S3) : ℝ := ((n : ℝ) + 1) * (1 - re z) - 1

/-- The cutoff functions. -/
noncomputable def cut (n : ℕ) (z : S3) : ℝ := smoothTransition (arg n z)

/-- The density of their derivatives. -/
noncomputable def cutD (n : ℕ) (z : S3) : ℝ := -((n : ℝ) + 1) * deriv smoothTransition (arg n z)

/-- The flux of the gradient of the fundamental solution. -/
noncomputable def flux (z : S3) : ℝ := -(1 / (4 * π ^ 2)) * (kJ (re z) + re z)

end QOU.FluidDynamics.S3
