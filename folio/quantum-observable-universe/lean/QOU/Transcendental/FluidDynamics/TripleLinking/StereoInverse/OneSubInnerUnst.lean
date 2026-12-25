import QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse.InnerFrameNeg
import QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse.SqLNonneg
import QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse.Structure

/-!
# The inverse of the stereographic projection from a point of the 3-sphere: `one_sub_inner_unst`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse`.

Archimedean step: T2 `one_sub_inner_unst`

-- Ref: [dgkmsv2009] §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3

namespace QOU.TripleLinking

lemma one_sub_inner_unst (p : S3) (y : E3) : 1 - inner ℝ p.v (unst p y).v = 2 * (sqL y + 1)⁻¹ := by
  have h := sqL_nonneg y
  have h' : sqL y + 1 ≠ 0 := by linarith
  show 1 - inner ℝ p.v (unstV p.v y) = _
  rw [unstV, real_inner_smul_right, inner_add_right, real_inner_smul_right, real_inner_smul_right, inner_frame_neg, real_inner_self_eq_norm_sq, p.norm_v]
  field_simp; ring

end QOU.TripleLinking
