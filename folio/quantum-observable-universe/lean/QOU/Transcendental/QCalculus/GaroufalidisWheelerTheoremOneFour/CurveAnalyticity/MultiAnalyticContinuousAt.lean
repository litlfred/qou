/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.CurveAnalyticity.MultiAnalyticAn0

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `MultiAnalytic.continuousAt`

Functions that are continuous and analytic along every analytic curve.

Archimedean step: T3 `MultiAnalytic.continuousAt`
-/

open Complex Metric Set Filter Topology MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] {E' : Type*} [NormedAddCommGroup E'] [NormedSpace ℂ E'] [CompleteSpace E] [CompleteSpace E']

variable {f g : E → ℂ} {x : E}

theorem MultiAnalytic.continuousAt (h : MultiAnalytic f x) : ContinuousAt f x := h.an0.1

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
