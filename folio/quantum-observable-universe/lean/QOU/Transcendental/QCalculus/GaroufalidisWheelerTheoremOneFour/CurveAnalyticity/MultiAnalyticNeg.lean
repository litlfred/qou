/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.CurveAnalyticity.MultiAnalyticMul

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `MultiAnalytic.neg`

Functions that are continuous and analytic along every analytic curve.

Archimedean step: T3 `MultiAnalytic.neg`
-/

open Complex Metric Set Filter Topology MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] {E' : Type*} [NormedAddCommGroup E'] [NormedSpace ℂ E'] [CompleteSpace E] [CompleteSpace E']

variable {f g : E → ℂ} {x : E}

theorem MultiAnalytic.neg (hf : MultiAnalytic f x) : MultiAnalytic (fun y => -f y) x := by
  filter_upwards [hf] with y h1
  exact ⟨h1.1.neg, fun u s hu hs => (h1.2 u s hu hs).neg⟩

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
