import QOU.Transcendental.FluidDynamics.TripleLinking.TubeOfCurve.Defs

/-!
# The circle around a regular curve has the linking number one: `contDiff_ring3`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.TubeOfCurve`.

Archimedean step: T2 `contDiff_ring3`

-- Ref: C. F. Gauss, linking integral; [dgkmsv2009] §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3

namespace QOU.TripleLinking

lemma contDiff_ring3 (x₀ N M : E3) : ContDiff ℝ 1 fun q : ℝ × ℝ => ring3 x₀ N M q.1 q.2 := by unfold ring3; fun_prop

end QOU.TripleLinking
