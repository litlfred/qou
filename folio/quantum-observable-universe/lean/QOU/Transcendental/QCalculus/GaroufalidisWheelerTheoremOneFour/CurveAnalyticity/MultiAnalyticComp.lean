/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.CurveAnalyticity.MultiAnalyticConst

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `MultiAnalytic.comp`

Functions that are continuous and analytic along every analytic curve.

Archimedean step: T3 `MultiAnalytic.comp`
-/

open Complex Metric Set Filter Topology MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] {E' : Type*} [NormedAddCommGroup E'] [NormedSpace ℂ E'] [CompleteSpace E] [CompleteSpace E']

variable {f g : E → ℂ} {x : E}

theorem MultiAnalytic.comp {φ : E' → E} {y : E'} (h : MultiAnalytic f x) (hφ : AnalyticAt ℂ φ y) (hy : φ y = x) : MultiAnalytic (fun y => f (φ y)) y := by
  filter_upwards [hφ.eventually_analyticAt, (show Tendsto φ (𝓝 y) (𝓝 x) from hy ▸ hφ.continuousAt).eventually h] with t h1 h2
  exact ⟨ContinuousAt.comp (g := f) h2.1 h1.continuousAt, fun u s hu hs => h2.2 (fun s => φ (u s)) s (AnalyticAt.comp_of_eq h1 hu hs) (by simp only [hs])⟩

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
