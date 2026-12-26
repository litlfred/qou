/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.CurveAnalyticity.MultiAnalyticContinuousAt

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `MultiAnalytic.congr`

Functions that are continuous and analytic along every analytic curve.

Archimedean step: T3 `MultiAnalytic.congr`
-/

open Complex Metric Set Filter Topology MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] {E' : Type*} [NormedAddCommGroup E'] [NormedSpace ℂ E'] [CompleteSpace E] [CompleteSpace E']

variable {f g : E → ℂ} {x : E}

theorem MultiAnalytic.congr (h : MultiAnalytic f x) (e : g =ᶠ[𝓝 x] f) : MultiAnalytic g x := by
  filter_upwards [h, e.eventually_nhds] with y h1 h2 using h1.congr h2

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
