import QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse.Structure

/-!
# The inverse of the stereographic projection from a point of the 3-sphere: `contDiffAt_stE`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse`.

Archimedean step: T2 `contDiffAt_stE`

-- Ref: [dgkmsv2009] §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3

namespace QOU.TripleLinking

lemma contDiffAt_stE {n : WithTop ℕ∞} {p x : E4} (h : 1 - inner ℝ p x ≠ 0) : ContDiffAt ℝ n (stereoExt p) x := by
  refine contDiffAt_pi.2 fun i => ContDiffAt.div ?_ (contDiffAt_const.sub (innerSL ℝ p).contDiff.contDiffAt) h
  exact ((ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 3 => ℝ) i).comp (coordL p)).contDiff.contDiffAt

end QOU.TripleLinking
