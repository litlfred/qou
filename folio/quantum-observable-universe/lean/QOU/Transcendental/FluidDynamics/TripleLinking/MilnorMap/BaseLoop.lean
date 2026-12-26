import QOU.Transcendental.FluidDynamics.TripleLinking.MilnorMap.Defs

/-!
# Milnor's invariant of a three-component link exists and is unique: `baseLoop`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.MilnorMap`.

Archimedean step: T2 `baseLoop`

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

lemma baseLoop (L : Link3) : BaseLoop L.X L.Y (L.base : Off L.X L.Y).1 L.Z :=
  ⟨⟨isEmbedding_v.continuous_iff.2 L.hZ.smooth.continuous, L.hZ.periodic⟩, fun s => ⟨fun t => (L.hZX s t).symm, fun t => L.hYZ t s⟩, rfl⟩

end Link3

end QOU.TripleLinking
