import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoCone.Defs

/-!
# The linking integral on the 3-sphere and the stereographic projection: `ang_flat`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoCone`.

Archimedean step: T2 `ang_flat`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set Real

namespace QOU.FluidDynamics.S3

lemma ang_flat {ρ : ℝ} {W p : E4} (u v : E4) (hp : dot4 p p = 1) (hW : dot4 W p = 0) :
    ang ((2 * ρ * (1 - ρ)) • W + (1 - 2 * ρ) • p) ((2 - 4 * ρ) • W + (-2 : ℝ) • p) ((2 * ρ * (1 - ρ)) • u) ((-(2 * ρ * (1 - ρ))) • v) =
      (2 * ρ * (1 - ρ)) ^ 2 * (1 + (2 * ρ - 1) ^ 2) / ((2 * ρ * (1 - ρ)) ^ 2 * dot4 W W + (2 * ρ - 1) ^ 2) ^ 2 * det4 W p u v := by
  have e : det4 ((2 * ρ * (1 - ρ)) • W + (1 - 2 * ρ) • p) ((2 - 4 * ρ) • W + (-2 : ℝ) • p) ((2 * ρ * (1 - ρ)) • u)
      ((-(2 * ρ * (1 - ρ))) • v) = (2 * ρ * (1 - ρ)) ^ 2 * (1 + (2 * ρ - 1) ^ 2) * det4 W p u v := by
    simp only [det4, PiLp.add_apply, PiLp.smul_apply, smul_eq_mul]; ring
  have e2 : dot4 ((2 * ρ * (1 - ρ)) • W + (1 - 2 * ρ) • p) ((2 * ρ * (1 - ρ)) • W + (1 - 2 * ρ) • p) =
      (2 * ρ * (1 - ρ)) ^ 2 * dot4 W W + (2 * ρ - 1) ^ 2 := by
    have : dot4 ((2 * ρ * (1 - ρ)) • W + (1 - 2 * ρ) • p) ((2 * ρ * (1 - ρ)) • W + (1 - 2 * ρ) • p) =
        (2 * ρ * (1 - ρ)) ^ 2 * dot4 W W + 2 * (2 * ρ * (1 - ρ)) * (1 - 2 * ρ) * dot4 W p + (1 - 2 * ρ) ^ 2 * dot4 p p := by
      simp only [dot4, PiLp.add_apply, PiLp.smul_apply, smul_eq_mul]; ring
    rw [this, hp, hW]; ring
  rw [ang, e, e2, mul_div_right_comm]

end QOU.FluidDynamics.S3
