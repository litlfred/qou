import QOU.Transcendental.FluidDynamics.TripleLinking.MilnorMap.Defs

/-!
# Milnor's invariant of a three-component link exists and is unique: `pLoop_pathOf`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.MilnorMap`.

Archimedean step: T2 `pLoop_pathOf`

-- Ref: J. Milnor, *Link groups*, §5; [dgkmsv2009] §5.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open BraidKnotOctonion.MilnorTriple
open scoped Quaternion

namespace QOU.TripleLinking

lemma pLoop_pathOf {X Y : ℝ → S3} {a : Off X Y} {C : ℝ → S3} (h : BaseLoop X Y a C) : pLoop (pathOf h) = C := funext fun s => by
  have hs := fract_mem s
  show ((pathOf h).extend (Int.fract s)).1 = C s
  rw [eq_fract h.per.per s]
  exact congrArg Subtype.val ((pathOf h).extend_extends' ⟨_, hs⟩)

end QOU.TripleLinking
