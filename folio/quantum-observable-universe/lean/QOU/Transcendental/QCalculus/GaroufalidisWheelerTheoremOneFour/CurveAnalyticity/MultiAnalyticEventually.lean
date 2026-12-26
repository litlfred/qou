/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.CurveAnalyticity.CurveAnalyticCongr

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `MultiAnalytic.eventually`

Functions that are continuous and analytic along every analytic curve.

Archimedean step: T3 `MultiAnalytic.eventually`
-/

open Complex Metric Set Filter Topology MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] {E' : Type*} [NormedAddCommGroup E'] [NormedSpace ℂ E'] [CompleteSpace E] [CompleteSpace E']

variable {f g : E → ℂ} {x : E}

theorem MultiAnalytic.eventually (h : MultiAnalytic f x) : ∀ᶠ y in 𝓝 x, MultiAnalytic f y := Filter.Eventually.eventually_nhds h

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
