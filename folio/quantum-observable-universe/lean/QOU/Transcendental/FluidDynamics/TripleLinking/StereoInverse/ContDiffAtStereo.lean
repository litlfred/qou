import QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse.ContDiffAtStE
import QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse.OneSubInnerNe
import QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse.Structure

/-!
# The inverse of the stereographic projection from a point of the 3-sphere: `contDiffAt_stereo`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse`.

Archimedean step: T2 `contDiffAt_stereo`

-- Ref: [dgkmsv2009] §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3

namespace QOU.TripleLinking

/-- The stereographic image of a smooth curve is smooth. -/
lemma contDiffAt_stereo {c : ℝ → S3} (h : ContDiff ℝ 1 fun s => (c s).v) {p : S3} {s : ℝ} (hp : c s ≠ p) : ContDiffAt ℝ 1 (fun s => stereo p (c s)) s :=
  ContDiffAt.comp (g := stereoExt p.v) (f := fun s => (c s).v) s (contDiffAt_stE (one_sub_inner_ne.1 hp)) h.contDiffAt

end QOU.TripleLinking
