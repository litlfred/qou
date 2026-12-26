import QOU.Transcendental.FluidDynamics.TripleLinking.MilnorMap.Defs

/-!
# Milnor's invariant of a three-component link exists and is unique: `knotPair`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.MilnorMap`.

Archimedean step: T2 `knotPair`

-- Ref: J. Milnor, *Link groups*, §5; [dgkmsv2009] §5.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open BraidKnotOctonion.MilnorTriple
open scoped Quaternion

namespace QOU.TripleLinking

namespace Link3

lemma knotPair (L : Link3) : KnotPair L.X L.Y := ⟨L.hX, L.hY, L.hXY⟩

end Link3

end QOU.TripleLinking
