/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.CurveAnalyticity.MultiAnalyticAlong

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `MultiAnalytic.of_analyticAt`

Functions that are continuous and analytic along every analytic curve.

Archimedean step: T3 `MultiAnalytic.of_analyticAt`
-/

open Complex Metric Set Filter Topology MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] {E' : Type*} [NormedAddCommGroup E'] [NormedSpace ℂ E'] [CompleteSpace E] [CompleteSpace E']

variable {f g : E → ℂ} {x : E}

theorem MultiAnalytic.of_analyticAt (h : AnalyticAt ℂ f x) : MultiAnalytic f x := by
  filter_upwards [h.eventually_analyticAt] with y hy
  exact ⟨hy.continuousAt, fun u s hu hs => (AnalyticAt.comp_of_eq hy hu hs).differentiableAt⟩

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
