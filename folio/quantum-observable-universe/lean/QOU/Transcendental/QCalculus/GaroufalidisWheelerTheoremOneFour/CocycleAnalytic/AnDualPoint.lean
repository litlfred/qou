/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.CocycleAnalytic.AnaIntegralPoint

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `an_dualPoint`

The continued cocycle of `S` is analytic at regular points, for `τ` off the negative real axis.

Archimedean step: T3 `an_dualPoint`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

variable {n : ℕ}

/-- the involution on the space of points -/
noncomputable def dualPoint (x : PointSpace n) : PointSpace n := (dualArg x.2.2 x.2.1 x.1, dualParam x.2.2 x.2.1, x.2.2)

theorem an_dualPoint (x : PointSpace n) : AnalyticAt ℂ dualPoint x := by
  refine AnalyticAt.prod ?_ (AnalyticAt.prod (AnalyticAt.prod (AnalyticAt.pi fun i => ?_) (AnalyticAt.pi fun i => ?_)) (an_t x))
  · exact ((an_z x).add (Finset.analyticAt_fun_sum _ fun i _ => (an_shiftA i x).sub (an_shiftB i x))).add (analyticAt_const.mul (analyticAt_const.add (an_t x)))
  · exact ((an_t x).sub analyticAt_const).sub (an_al i x)
  · exact (analyticAt_const.mul ((an_t x).sub analyticAt_const)).sub (an_be i x)

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
