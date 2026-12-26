/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.CurveAnalyticity.MultiAnalyticSub

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `MultiAnalytic.mul`

Functions that are continuous and analytic along every analytic curve.

Archimedean step: T3 `MultiAnalytic.mul`
-/

open Complex Metric Set Filter Topology MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] {E' : Type*} [NormedAddCommGroup E'] [NormedSpace ℂ E'] [CompleteSpace E] [CompleteSpace E']

variable {f g : E → ℂ} {x : E}

theorem MultiAnalytic.mul (hf : MultiAnalytic f x) (hg : MultiAnalytic g x) : MultiAnalytic (fun y => f y * g y) x := by
  filter_upwards [hf, hg] with y h1 h2
  exact ⟨h1.1.mul h2.1, fun u s hu hs => (h1.2 u s hu hs).mul (h2.2 u s hu hs)⟩

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
