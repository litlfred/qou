import QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse.ContDiffUnstV
import QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse.Structure

/-!
# The inverse of the stereographic projection from a point of the 3-sphere: `continuous_unst`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse`.

Archimedean step: T2 `continuous_unst`

-- Ref: [dgkmsv2009] §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3

namespace QOU.TripleLinking

lemma continuous_unst (p : S3) : Continuous (unst p) := isEmbedding_v.continuous_iff.2 (contDiff_unstV (n := 0) p.v).continuous

end QOU.TripleLinking
