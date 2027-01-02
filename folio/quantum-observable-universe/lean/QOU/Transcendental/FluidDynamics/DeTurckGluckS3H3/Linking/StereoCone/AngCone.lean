import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoCone.Defs

/-!
# The linking integral on the 3-sphere and the stereographic projection: `ang_cone`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoCone`.

Archimedean step: T2 `ang_cone`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set Real

namespace QOU.FluidDynamics.S3

lemma ang_cone (ρ : ℝ) (A B u v : E4) : ang (ρ • A - (1 - ρ) • B) (A + B) (ρ • u) ((-(1 - ρ)) • v) =
    ρ * (1 - ρ) / dot4 (ρ • A - (1 - ρ) • B) (ρ • A - (1 - ρ) • B) ^ 2 * -det4 A B u v := by
  have e : det4 (ρ • A - (1 - ρ) • B) (A + B) (ρ • u) ((-(1 - ρ)) • v) = ρ * (1 - ρ) * -det4 A B u v := by
    simp only [det4, PiLp.sub_apply, PiLp.add_apply, PiLp.smul_apply, smul_eq_mul]; ring
  rw [ang, e, mul_div_right_comm]

end QOU.FluidDynamics.S3
