import QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse.StereoUnst
import QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse.Structure
import QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse.UnstNe

/-!
# The inverse of the stereographic projection from a point of the 3-sphere: `unst_stereo`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse`.

Archimedean step: T2 `unst_stereo`

-- Ref: [dgkmsv2009] §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3

namespace QOU.TripleLinking

lemma unst_stereo {p x : S3} (h : x ≠ p) : unst p (stereo p x) = x := stereo_inj (unst_ne _ _) h (stereo_unst _ _)

end QOU.TripleLinking
