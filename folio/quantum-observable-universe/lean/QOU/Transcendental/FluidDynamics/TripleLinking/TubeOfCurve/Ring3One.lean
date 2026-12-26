import QOU.Transcendental.FluidDynamics.TripleLinking.TubeOfCurve.Defs

/-!
# The circle around a regular curve has the linking number one: `ring3_one`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.TubeOfCurve`.

Archimedean step: T2 `ring3_one`

-- Ref: C. F. Gauss, linking integral; [dgkmsv2009] §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3

namespace QOU.TripleLinking

lemma ring3_one (x₀ N M : E3) (ρ : ℝ) : ring3 x₀ N M ρ 1 = ring3 x₀ N M ρ 0 := by simp [ring3]

end QOU.TripleLinking
