import QOU.Transcendental.FluidDynamics.TripleLinking.CompositionLaw.Defs

/-!
# The composition law for Pontryagin's invariant: `mem`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.CompositionLaw`.

Archimedean step: T2 `mem`

-- Ref: [dgkmsv2009] §5; J. Milnor, *Link groups*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma BaseLoop.mem {X Y : ℝ → S3} {b : S3} {c : ℝ → S3} (h : BaseLoop X Y b c) : b ∈ Off X Y := h.base ▸ h.off 0

end QOU.TripleLinking
