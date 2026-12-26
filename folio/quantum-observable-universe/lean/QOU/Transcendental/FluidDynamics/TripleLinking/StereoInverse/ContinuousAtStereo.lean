import QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse.ContDiffAtStE
import QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse.OneSubInnerNe
import QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse.Structure

/-!
# The inverse of the stereographic projection from a point of the 3-sphere: `continuousAt_stereo`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse`.

Archimedean step: T2 `continuousAt_stereo`

-- Ref: [dgkmsv2009] §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3

namespace QOU.TripleLinking

lemma continuousAt_stereo {p x : S3} (h : x ≠ p) : ContinuousAt (stereo p) x :=
  ContinuousAt.comp (g := stereoExt p.v) (f := S3.v) (contDiffAt_stE (n := 0) (one_sub_inner_ne.1 h)).continuousAt isEmbedding_v.continuous.continuousAt

end QOU.TripleLinking
