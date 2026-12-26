import QOU.Transcendental.FluidDynamics.TripleLinking.LoopFunctionals.Defs

/-!
# The linking numbers of a loop as additive functions: `perCurve_perL`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.LoopFunctionals`.

Archimedean step: T2 `perCurve_perL`

-- Ref: [dgkmsv2009] §2; J. Milnor, *Link groups*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma perCurve_perL {c : ℝ → S3} (h : Continuous c) (h1 : c 1 = c 0) : PerCurve (perL c) :=
  ⟨ContinuousOn.comp_fract'' h.continuousOn h1.symm, fun s => by simp only [perL, Int.fract_add_one]⟩

end QOU.TripleLinking
