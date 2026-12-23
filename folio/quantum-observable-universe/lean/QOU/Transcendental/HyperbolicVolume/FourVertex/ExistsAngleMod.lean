import QOU.Transcendental.HyperbolicVolume.FourVertex.VolIdealTetInftyFlat

set_option autoImplicit false

/-!
# Ideal tetrahedra with four finite vertices: `exists_angle_mod`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.FourVertex`.

Archimedean step: T3 `exists_angle_mod`
-/

open MeasureTheory Set Complex QOU.FluidDynamics QOU.Archimedean.FiveTermProof
open scoped Real

namespace QOU.HyperbolicVolume

theorem exists_angle_mod (θ1 θ : ℝ) :
    ∃ δ : ℝ, 0 ≤ δ ∧ δ < 2 * π ∧ exp (((θ1 + δ : ℝ) : ℂ) * I) = exp ((θ : ℂ) * I) := by
  refine ⟨toIcoMod Real.two_pi_pos 0 (θ - θ1), (toIcoMod_mem_Ico' _ _).1,
    by simpa using (toIcoMod_mem_Ico' Real.two_pi_pos (θ - θ1)).2, ?_⟩
  have h := toIcoMod_add_toIcoDiv_zsmul Real.two_pi_pos 0 (θ - θ1)
  set n := toIcoDiv Real.two_pi_pos 0 (θ - θ1)
  have e : ((θ1 + toIcoMod Real.two_pi_pos 0 (θ - θ1) : ℝ) : ℂ) * I
      = (θ : ℂ) * I + (-n : ℤ) * (2 * π * I) := by
    have h' : toIcoMod Real.two_pi_pos 0 (θ - θ1) = θ - θ1 - n * (2 * π) := by
      rw [zsmul_eq_mul] at h; linarith
    rw [h']; push_cast; ring
  rw [e, Complex.exp_add, exp_int_mul_two_pi_mul_I, mul_one]

end QOU.HyperbolicVolume
