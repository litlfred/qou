import QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse.ContDiffAtStereo
import QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse.ContDiffUnstV
import QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse.Structure
import QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse.UnstStereo

/-!
# The inverse of the stereographic projection from a point of the 3-sphere: `deriv_stereo_ne`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse`.

Archimedean step: T2 `deriv_stereo_ne`

-- Ref: [dgkmsv2009] §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3

namespace QOU.TripleLinking

/-- The stereographic image of a regular curve is regular. -/
lemma deriv_stereo_ne {c : ℝ → S3} (h : ContDiff ℝ 1 fun s => (c s).v) {p : S3} {s : ℝ} (hp : c s ≠ p) (hr : deriv (fun s => (c s).v) s ≠ 0) :
    deriv (fun s => stereo p (c s)) s ≠ 0 := fun e => hr <| by
  have h1 := ((contDiffAt_stereo h hp).differentiableAt one_ne_zero).hasDerivAt
  rw [e] at h1
  have h2 := ((contDiff_unstV (n := 1) p.v).contDiffAt.differentiableAt one_ne_zero).hasFDerivAt (x := stereo p (c s)) |>.comp_hasDerivAt s h1
  rw [map_zero] at h2
  have cc : Continuous c := isEmbedding_v.continuous_iff.2 h.continuous
  refine (h2.congr_of_eventuallyEq ?_).deriv
  filter_upwards [cc.continuousAt.eventually_ne hp] with t ht
  exact (congrArg S3.v (unst_stereo ht)).symm

end QOU.TripleLinking
