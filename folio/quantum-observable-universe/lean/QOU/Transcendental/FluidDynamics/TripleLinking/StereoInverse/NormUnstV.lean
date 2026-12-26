import QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse.InnerFrameNeg
import QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse.SqLEq
import QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse.SqLNonneg

/-!
# The inverse of the stereographic projection from a point of the 3-sphere: `norm_unstV`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse`.

Archimedean step: T2 `norm_unstV`

-- Ref: [dgkmsv2009] §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3

namespace QOU.TripleLinking

lemma norm_unstV (p : S3) (y : E3) : ‖unstV p.v y‖ = 1 := by
  have h := sqL_nonneg y
  have e : ‖(2 : ℝ) • frame (-p.v) (WithLp.toLp 2 y) + (sqL y - 1) • p.v‖ ^ 2 = (sqL y + 1) ^ 2 := by
    rw [norm_add_sq_real, norm_smul, norm_smul, norm_frame (by rw [norm_neg, p.norm_v]), p.norm_v, real_inner_smul_left, real_inner_smul_right, real_inner_comm,
      inner_frame_neg, mul_pow, ← sqL_eq]
    simp only [Real.norm_eq_abs, mul_one, mul_zero, add_zero, sq_abs]; ring
  have e' := (sq_eq_sq₀ (norm_nonneg _) (by linarith)).1 e
  rw [unstV, norm_smul, e', Real.norm_of_nonneg (inv_nonneg.2 (by linarith)), inv_mul_cancel₀ (by linarith)]

end QOU.TripleLinking
