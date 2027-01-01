import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoFormula

/-!
# The linking number on the 3-sphere as the integral of the kernel `coneK`: `integral_ang_cone`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.LinkEq`.

Archimedean step: T2 `integral_ang_cone`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace QOU.FluidDynamics.S3

local infixl:74 " ⨯₃ " => crossProduct

/-- The cone with vertex `A = B = 0`. -/
lemma integral_ang_cone (A B u v : E4) :
    ∫ ρ in (0 : ℝ)..1, ang (ρ • A - (1 - ρ) • B) (A + B) (ρ • u) ((-(1 - ρ)) • v) = coneK A B * -det4 A B u v := by
  simp only [ang_cone, coneK, intervalIntegral.integral_mul_const]

end QOU.FluidDynamics.S3
