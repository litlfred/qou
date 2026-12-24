/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.CurveAnalyticity.MultiAnalyticCongr

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `MultiAnalytic.along`

Functions that are continuous and analytic along every analytic curve.

Archimedean step: T3 `MultiAnalytic.along`
-/

open Complex Metric Set Filter Topology MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] {E' : Type*} [NormedAddCommGroup E'] [NormedSpace ℂ E'] [CompleteSpace E] [CompleteSpace E']

variable {f g : E → ℂ} {x : E}

theorem MultiAnalytic.along (h : MultiAnalytic f x) {u : ℂ → E} {s : ℂ} (hu : AnalyticAt ℂ u s) (hs : u s = x) :
    AnalyticAt ℂ (fun s => f (u s)) s := by
  rw [analyticAt_iff_eventually_differentiableAt]
  filter_upwards [hu.eventually_analyticAt, (show Tendsto u (𝓝 s) (𝓝 x) from hs ▸ hu.continuousAt).eventually h] with t h1 h2
  exact h2.2 u t h1 rfl

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
