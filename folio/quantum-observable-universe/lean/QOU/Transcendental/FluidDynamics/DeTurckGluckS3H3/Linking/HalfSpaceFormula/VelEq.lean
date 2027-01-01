import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceForm
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.Deformation

/-!
# The linking integral in hyperbolic 3-space: `vel_eq`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceFormula`.

Archimedean step: T2 `vel_eq`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 1.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace QOU.FluidDynamics.H3

/-- The velocity in the frame. -/
lemma vel_eq {γ : ℝ → H3} {s : ℝ} (h : HasDerivAt (fun r => coord (γ r)) (deriv (fun r => coord (γ r)) s) s) :
    vel γ s = (γ s).t⁻¹ • WithLp.toLp 2 (deriv (fun r => coord (γ r)) s) := by
  have h1 : HasDerivAt (fun r => pos' (γ r)) (WithLp.toLp 2 (deriv (fun r => coord (γ r)) s)) s :=
    (PiLp.continuousLinearEquiv 2 ℝ fun _ : Fin 3 => ℝ).symm.toContinuousLinearMap.hasFDerivAt.comp_hasDerivAt s h
  rw [vel, h1.deriv]

end QOU.FluidDynamics.H3
