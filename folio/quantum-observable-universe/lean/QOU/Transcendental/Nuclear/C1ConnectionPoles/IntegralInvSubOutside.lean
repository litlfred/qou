import QOU.Transcendental.Nuclear.C1ConnectionPoles.IntegralInvSubInside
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
# `C1ConnectionPoles`, step 5 of 11: `integral_inv_sub_outside`

Split from `QOU.Transcendental.Nuclear.C1ConnectionPoles` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 integral_inv_sub_outside
-/

namespace QOU.QBeta.C1Poles
section ArgumentPrinciple
open Metric

/-- `∮_{|z|=R} (z−a)⁻¹ dz = 0` when `a` is outside the circle. -/
theorem integral_inv_sub_outside (a : ℂ) (R : ℝ) (hR : 0 ≤ R) (ha : R < ‖a‖) :
    (∮ z in C((0:ℂ), R), (z - a)⁻¹) = 0 := by
  have hne : ∀ z ∈ closedBall (0:ℂ) R, z - a ≠ 0 := by
    intro z hz h
    rw [sub_eq_zero] at h
    subst h
    simp only [mem_closedBall, Complex.dist_eq, sub_zero] at hz
    linarith
  refine Complex.circleIntegral_eq_zero_of_differentiable_on_off_countable
    hR Set.countable_empty ?_ ?_
  · exact ContinuousOn.inv₀ (by fun_prop) hne
  · intro z hz
    refine DifferentiableAt.inv (by fun_prop) (hne z ?_)
    exact ball_subset_closedBall hz.1

end ArgumentPrinciple
end QOU.QBeta.C1Poles
