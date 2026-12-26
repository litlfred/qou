import QOU.Transcendental.FluidDynamics.TripleLinking.CompositionLaw.Defs

/-!
# The composition law for Pontryagin's invariant: `chB_flat`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.CompositionLaw`.

Archimedean step: T2 `chB_flat`

-- Ref: [dgkmsv2009] §5; J. Milnor, *Link groups*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma chB_flat (X Y : ℝ → S3) (b : S3) (x : E3) : chB X Y b (zeroAt 2 x) = chB X Y b x := by simp [chB, zeroAt]

end QOU.TripleLinking
