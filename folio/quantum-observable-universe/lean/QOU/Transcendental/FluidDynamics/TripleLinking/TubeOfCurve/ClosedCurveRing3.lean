import QOU.Transcendental.FluidDynamics.TripleLinking.TubeOfCurve.ClosedCurveE3
import QOU.Transcendental.FluidDynamics.TripleLinking.TubeOfCurve.ContDiffRing3
import QOU.Transcendental.FluidDynamics.TripleLinking.TubeOfCurve.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.TubeOfCurve.Ring3One

/-!
# The circle around a regular curve has the linking number one: `closedCurve_ring3`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.TubeOfCurve`.

Archimedean step: T2 `closedCurve_ring3`

-- Ref: C. F. Gauss, linking integral; [dgkmsv2009] §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3

namespace QOU.TripleLinking

lemma closedCurve_ring3 (x₀ N M : E3) (ρ : ℝ) : ClosedCurve 1 (ring3 x₀ N M ρ) :=
  closedCurveE3 ((contDiff_ring3 x₀ N M).comp (contDiff_prodMk_right ρ)) (ring3_one _ _ _ _)

end QOU.TripleLinking
