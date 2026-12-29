import QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse.ContDiffSqL
import QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse.SqLNonneg
import QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse.Structure

/-!
# The inverse of the stereographic projection from a point of the 3-sphere: `contDiff_unstV`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse`.

Archimedean step: T2 `contDiff_unstV`

-- Ref: [dgkmsv2009] §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3

namespace QOU.TripleLinking

lemma contDiff_unstV {n : WithTop ℕ∞} (p : E4) : ContDiff ℝ n (unstV p) := by
  have h1 : ContDiff ℝ n fun y : E3 => (sqL y + 1)⁻¹ := (contDiff_sqL.add contDiff_const).inv fun y => by linarith [sqL_nonneg y]
  have h2 : ContDiff ℝ n fun y : E3 => frame (-p) (WithLp.toLp 2 y) :=
    ((frame (-p)).toContinuousLinearMap.comp (PiLp.continuousLinearEquiv 2 ℝ fun _ : Fin 3 => ℝ).symm.toContinuousLinearMap).contDiff
  exact h1.fun_smul ((contDiff_const.fun_smul h2).add ((contDiff_sqL.sub contDiff_const).fun_smul contDiff_const))

end QOU.TripleLinking
