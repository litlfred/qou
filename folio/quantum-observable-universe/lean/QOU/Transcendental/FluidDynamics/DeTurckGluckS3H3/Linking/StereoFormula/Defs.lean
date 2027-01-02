import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoCone

/-!
# The stereographic images of closed curves in the 3-sphere: definitions

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoFormula`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set Real

namespace QOU.FluidDynamics.S3

/-- The stereographic image in the hyperplane orthogonal to `p`. -/
noncomputable def flat (p x : E4) : E4 := (1 - dot4 p x)⁻¹ • (x - dot4 p x • p)

/-- The derivative of `flat p` in the direction `u`. -/
noncomputable def dflat (p x u : E4) : E4 := (1 - dot4 p x)⁻¹ • (u + dot4 p u • (flat p x - p))

/-- The coordinates in the hyperplane orthogonal to `p`. -/
noncomputable def coordL (p : E4) : E4 →L[ℝ] (Fin 3 → ℝ) :=
  (PiLp.continuousLinearEquiv 2 ℝ fun _ : Fin 3 => ℝ).toContinuousLinearMap.comp (comp (-p)).toContinuousLinearMap

end QOU.FluidDynamics.S3
