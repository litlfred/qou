import QOU.Transcendental.FluidDynamics.TripleLinking.LinkHomology.Defs

/-!
# Additive functions of loops in the complement of a two-component link: `symm`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.LinkHomology`.

Archimedean step: T2 `symm`

-- Ref: J. W. Alexander, *A proof and extension of the Jordan–Brouwer separation theorem*, Trans. AMS 23 (1922); [dgkmsv2009] §5.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3

namespace QOU.TripleLinking

lemma KnotPair.symm {X Y : ℝ → S3} (h : KnotPair X Y) : KnotPair Y X := ⟨h.hY, h.hX, fun s t => (h.disj t s).symm⟩

end QOU.TripleLinking
