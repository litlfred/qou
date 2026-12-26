import QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse.OneSubInnerUnst
import QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse.SqLNonneg
import QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse.Structure

/-!
# The inverse of the stereographic projection from a point of the 3-sphere: `stereo_unst`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse`.

Archimedean step: T2 `stereo_unst`

-- Ref: [dgkmsv2009] §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3

namespace QOU.TripleLinking

lemma stereo_unst (p : S3) (y : E3) : stereo p (unst p y) = y := by
  have h := sqL_nonneg y
  have h' : sqL y + 1 ≠ 0 := by linarith
  have c : comp (-p.v) (unstV p.v y) = (2 * (sqL y + 1)⁻¹) • WithLp.toLp 2 y := by
    have := comp_self (-p.v)
    rw [map_neg, neg_eq_zero] at this
    rw [unstV, map_smul, map_add, map_smul, map_smul, comp_frame (by rw [norm_neg, p.norm_v]), this, smul_zero, add_zero, smul_smul, mul_comm]
  ext i
  rw [stereo, one_sub_inner_unst]
  show comp (-p.v) (unstV p.v y) i / _ = _
  rw [c]
  show 2 * (sqL y + 1)⁻¹ * y i / _ = _
  field_simp

end QOU.TripleLinking
