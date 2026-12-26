import QOU.Transcendental.FluidDynamics.TripleLinking.LinkHomology.Defs

/-!
# Additive functions of loops in the complement of a two-component link: `curves`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.LinkHomology`.

Archimedean step: T2 `curves`

-- Ref: J. W. Alexander, *A proof and extension of the Jordan–Brouwer separation theorem*, Trans. AMS 23 (1922); [dgkmsv2009] §5.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3

namespace QOU.TripleLinking

lemma KnotPair.curves {X Y : ℝ → S3} (h : KnotPair X Y) : CurvePair X Y := ⟨h.hX.smooth, h.hY.smooth, h.hX.periodic, h.hY.periodic, h.disj⟩

end QOU.TripleLinking
