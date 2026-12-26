import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.Defs

/-!
# A path from `1` to `exp (-2π t i)` and the degree of the loop of rotations that it gives: `contDiff_stdW`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop`.

Archimedean step: T2 `contDiff_stdW`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma contDiff_stdW : ContDiff ℝ 1 fun q : ℝ × ℝ => stdW q.1 q.2 := by
  have rotIQ' : ∀ {f : ℝ × ℝ → ℝ}, ContDiff ℝ 1 f → ContDiff ℝ 1 fun q => rotIQ (f q) := fun {f} hf =>
    ((contDiff_cos.comp hf).smul contDiff_const).add ((contDiff_sin.comp hf).smul contDiff_const)
  have rotKQ' : ∀ {f : ℝ × ℝ → ℝ}, ContDiff ℝ 1 f → ContDiff ℝ 1 fun q => rotKQ (f q) := fun hf =>
    ((contDiff_cos.comp hf).smul contDiff_const).add ((contDiff_sin.comp hf).smul contDiff_const)
  have a : ContDiff ℝ 1 fun q : ℝ × ℝ => riseA q.1 := isSmoothStep_riseA.smooth.comp contDiff_fst
  have b : ContDiff ℝ 1 fun q : ℝ × ℝ => riseB q.1 := isSmoothStep_riseB.smooth.comp contDiff_fst
  have t : ∀ c : ℝ, ContDiff ℝ 1 fun q : ℝ × ℝ => c * q.2 := fun c => contDiff_const.mul contDiff_snd
  have c1 := rotIQ' (t π)
  have c2 := rotKQ' ((contDiff_const (c := π / 2)).mul a)
  have c3 := rotIQ' (t π).neg
  have c4 := rotIQ' (t (2 * π))
  have c5 := rotKQ' ((contDiff_const (c := π / 2)).mul b).neg
  have c6 := rotIQ' (t (2 * π)).neg
  have d1 := (c1.mul c2).mul c3
  have d2 := (c4.mul c5).mul c6
  exact d1.mul d2

end QOU.TripleLinking
