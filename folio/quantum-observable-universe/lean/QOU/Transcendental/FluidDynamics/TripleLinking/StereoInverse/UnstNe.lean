import QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse.OneSubInnerUnst
import QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse.SqLNonneg
import QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse.Structure

/-!
# The inverse of the stereographic projection from a point of the 3-sphere: `unst_ne`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse`.

Archimedean step: T2 `unst_ne`

-- Ref: [dgkmsv2009] §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3

namespace QOU.TripleLinking

lemma unst_ne (p : S3) (y : E3) : unst p y ≠ p := fun e => by
  have h := one_sub_inner_unst p y
  have h' := sqL_nonneg y
  rw [e, real_inner_self_eq_norm_sq, p.norm_v] at h
  have : 0 < 2 * (sqL y + 1)⁻¹ := by positivity
  norm_num at h; linarith

end QOU.TripleLinking
