import QOU.Transcendental.Nuclear.C1ConnectionPoles.QThetaWindingStep
import QOU.Transcendental.Nuclear.C1ConnectionPoles
import Mathlib.Tactic
import Mathlib.Topology.Algebra.InfiniteSum.Ring
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Analysis.Complex.LocallyUniformLimit
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.MeasureTheory.Integral.CircleIntegral
import QOU.Transcendental.MathlibExt.CircleIntegralFinsetSum.AnalyticOrderAtEqOfFinsetFactorisation
import QOU.Core.ZPowAnnulusMajorant
import QOU.Core.QThetaPairing

/-!
# `C1ConnectionPoles`, step 4 of 11: `integral_inv_sub_inside`

Split from `QOU.Transcendental.Nuclear.C1ConnectionPoles` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 integral_inv_sub_inside
-/

namespace QOU.QBeta.C1Poles
section ArgumentPrinciple
open Metric

/-- `∮_{|z|=R} (z−a)⁻¹ dz = 2πi` when `a` is inside the circle. -/
theorem integral_inv_sub_inside (a : ℂ) (R : ℝ) (ha : ‖a‖ < R) :
    (∮ z in C((0:ℂ), R), (z - a)⁻¹) = 2 * Real.pi * Complex.I := by
  refine circleIntegral.integral_sub_inv_of_mem_ball ?_
  simpa [Complex.dist_eq] using ha

end ArgumentPrinciple
end QOU.QBeta.C1Poles
