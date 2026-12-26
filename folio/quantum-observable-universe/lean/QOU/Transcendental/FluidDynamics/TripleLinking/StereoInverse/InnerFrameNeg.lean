import QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse.Defs

/-!
# The inverse of the stereographic projection from a point of the 3-sphere: `inner_frame_neg`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse`.

Archimedean step: T2 `inner_frame_neg`

-- Ref: [dgkmsv2009] §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3

namespace QOU.TripleLinking

lemma inner_frame_neg {p : E4} (a : EuclideanSpace ℝ (Fin 3)) : inner ℝ p (frame (-p) a) = 0 := by
  have := inner_frame (-p) a
  rwa [inner_neg_left, neg_eq_zero] at this

end QOU.TripleLinking
